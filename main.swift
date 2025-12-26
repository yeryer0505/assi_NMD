import Foundation

struct Contact {
    let id: Int
    var name: String
    var phone: String?
    var email: String?
}

var contacts: [Contact] = []
var contactMap: [Int: Contact] = [:]
var phoneNumbers: Set<String> = []

var nextId = 1
var isRunning = true

func showMenu() {
    print("""
    
    Contact Manager:
    1. Add Contact
    2. View All Contacts
    3. Search Contact by Name
    4. Delete Contact
    5. Exit
    Choose an option:
    """)
}

while isRunning {
    showMenu()
    
    guard let choice = readLine()?.trimmingCharacters(in: .whitespacesAndNewlines) else {
        continue
    }
    
    switch choice {
    case "1":
        print("Enter name:")
        let name = readLine()?.trimmingCharacters(in: .whitespacesAndNewlines) ?? "Unknown"
        
        print("Enter phone (optional):")
        let phoneInput = readLine()?.trimmingCharacters(in: .whitespacesAndNewlines)
        let phone = phoneInput?.isEmpty == true ? nil : phoneInput
        
        print("Enter email (optional):")
        let emailInput = readLine()?.trimmingCharacters(in: .whitespacesAndNewlines)
        let email = emailInput?.isEmpty == true ? nil : emailInput
        
        let contact = Contact(id: nextId, name: name, phone: phone, email: email)
        contacts.append(contact)
        contactMap[nextId] = contact
        
        if let phone = phone {
            phoneNumbers.insert(phone)
        }
        
        print("Contact added successfully.")
        nextId += 1
        
    case "2":
        if contacts.isEmpty {
            print("No contacts available.")
        } else {
            for contact in contacts {
                print("""
                ID: \(contact.id)
                Name: \(contact.name)
                Phone: \(contact.phone ?? "N/A")
                Email: \(contact.email ?? "N/A")
                ---------------------
                """)
            }
        }
        
    case "3":
        print("Enter name to search:")
        let query = readLine()?
            .trimmingCharacters(in: .whitespacesAndNewlines)
            .lowercased() ?? ""
        
        if let found = contacts.first(where: {
            $0.name.lowercased().contains(query)
        }) {
            let contactInfo: (String, String?) = (found.name, found.phone)
            
            print("Found contact:")
            print("Name: \(contactInfo.0)")
            print("Phone: \(contactInfo.1 ?? "N/A")")
        } else {
            print("Contact not found.")
        }
        
    case "4":
        print("Enter contact ID to delete:")
        if let input = readLine(), let id = Int(input) {
            if let removed = contactMap[id] {
                contacts.removeAll { $0.id == id }
                contactMap.removeValue(forKey: id)
                
                if let phone = removed.phone {
                    phoneNumbers.remove(phone)
                }
                
                print("Contact deleted.")
            } else {
                print("Invalid ID.")
            }
        } else {
            print("Please enter a valid number.")
        }
        
    case "5":
        isRunning = false
        print("Exiting Contact Manager.")
        
    default:
        print("Invalid option. Try again.")
    }
}

