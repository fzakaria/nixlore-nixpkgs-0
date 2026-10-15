From: "staticdev" <staticdev-support@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nextcloudPackages: update apps and add missing nc35 apps
Date: Thu, 15 Oct 2026 12:34:50 +0000
Message-ID: <574438.patch.beb15b516b8d@nixpkgs.nixlore.dev>
In-Reply-To: <574438@nixpkgs.nixlore.dev>
References: <574438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574438/commits/beb15b516b8d04088dc9f0ed117ad92567530634
X-GitHub-Login: staticdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/nextcloud/packages/33.json | 74 ++++++++++++------------
 pkgs/servers/nextcloud/packages/34.json | 68 +++++++++++-----------
 pkgs/servers/nextcloud/packages/35.json | 76 ++++++++++++++++---------
 3 files changed, 119 insertions(+), 99 deletions(-)

diff --git a/pkgs/servers/nextcloud/packages/33.json b/pkgs/servers/nextcloud/packages/33.json
index 4dfc48c62ac1..e2bae6e28fce 100644
--- a/pkgs/servers/nextcloud/packages/33.json
+++ b/pkgs/servers/nextcloud/packages/33.json
@@ -70,9 +70,9 @@
     ]
   },
   "cookbook": {
-    "hash": "sha256-g1xXY7yaUTSZcXC7sXEbhTVZHXMdZlWSCMX8N3+FsYw=",
-    "url": "https://github.com/nextcloud/cookbook/releases/download/v0.11.11/cookbook.tar.gz",
-    "version": "0.11.11",
+    "hash": "sha256-gkOjTJXMp0szr497tGS1dIfSp3RzBt0grYTzWAmSSa8=",
+    "url": "https://github.com/nextcloud/cookbook/releases/download/v0.11.12/cookbook.tar.gz",
+    "version": "0.11.12",
     "description": "A library for all your recipes. It uses JSON files following the schema.org recipe format. To add a recipe to the collection, you can paste in the URL of the recipe, and the provided web page will be parsed and downloaded to whichever folder you specify in the app settings.",
     "homepage": "https://github.com/nextcloud/cookbook/",
     "licenses": [
@@ -100,9 +100,9 @@
     ]
   },
   "deck": {
-    "hash": "sha256-lU1kys648f+2dE+g99KZAicimjEM1/0AAf+kchSuuG8=",
-    "url": "https://github.com/nextcloud-releases/deck/releases/download/v1.17.5/deck-v1.17.5.tar.gz",
-    "version": "1.17.5",
+    "hash": "sha256-iJqRhv903G13txm6gboW8woj4Mwf0QCVTX1+FT0tSV4=",
+    "url": "https://github.com/nextcloud-releases/deck/releases/download/v1.17.7/deck-v1.17.7.tar.gz",
+    "version": "1.17.7",
     "description": "Deck is a kanban style organization tool aimed at personal planning and project organization for teams integrated with Nextcloud.\n\n\n- 📥 Add your tasks to cards and put them in order\n- 📄 Write down additional notes in Markdown\n- 🔖 Assign labels for even better organization\n- 👥 Share with your team, friends or family\n- 📎 Attach files and embed them in your Markdown description\n- 💬 Discuss with your team using comments\n- ⚡ Keep track of changes in the activity stream\n- 🚀 Get your project organized",
     "homepage": "https://github.com/nextcloud/deck",
     "licenses": [
@@ -120,29 +120,19 @@
     ]
   },
   "end_to_end_encryption": {
-    "hash": "sha256-GZCGN5gPf/kJEHYexjzXO+vHBza+ASOznz3AmUjzcn0=",
-    "url": "https://github.com/nextcloud-releases/end_to_end_encryption/releases/download/v2.4.0/end_to_end_encryption-v2.4.0.tar.gz",
-    "version": "2.4.0",
+    "hash": "sha256-nyrR9CepIruM7dGtnUU+/u37JpSJXEtHEgIaf2idedY=",
+    "url": "https://github.com/nextcloud-releases/end_to_end_encryption/releases/download/v2.5.0/end_to_end_encryption-v2.5.0.tar.gz",
+    "version": "2.5.0",
     "description": "## **End-to-End Encryption**\n\n### For End Users\n\n**Protect your most sensitive files with strong encryption.**\n\nThe End-to-End Encryption app gives you complete control over your data privacy.\nWith this app, you can encrypt specific folders so that only you (and those you trust) can access their contents.\nYour files are encrypted on your device before they reach the server, ensuring that no one—not even the server administrator—can read them.\n\n**Benefits:**\n- 🔒 **True privacy**: Files are encrypted on your device and can only be decrypted by you\n- 📱 **Works across all platforms**: Fully supported on desktop, Android, iOS clients, and as you wish even in the browser\n- 🎯 **Selective encryption**: Choose which folders to encrypt\n- 🛡️ **Secure sharing**: Share encrypted files with other users or even secure public upload using the encrypted file drop\n\n---\n\n### For Administrators\n\n**Enterprise-ready end-to-end encryption infrastructure for your Nextcloud instance.**\n\nThis app provides all the necessary server-side APIs and infrastructure to enable End-to-End encryption (E2EE) for your users.\nIt ensures that encrypted data remains secure throughout its lifecycle on your server.\n\n**Technical highlights:**\n- 🔐 **Complete API suite**: Provides all client-side APIs needed for E2EE implementation\n- 🔒 **Secure FileDrop integration**: Enables secure file sharing with encryption\n- 🛡️ **Zero-knowledge architecture**: Server never has access to encryption keys\n- ⚙️ **Group restrictions**: Limit app usage to specific user groups if needed\n- 🔄 **Background job management**: Automatic rollback handling for failed operations\n\n### Setup\nThis application provides the server-side infrastructure for end-to-end encryption, but it requires client support to function.\nTo enable end-to-end encryption, users will need to install the corresponding client-side app on their devices (desktop, Android, iOS) or use the web client.\n\nUsing the web interface, after enabling it in the personal settings, allows you to encrypt files and folders directly in the browser,\nproviding a seamless experience without needing additional software. But also requires some kind of trust in the server as the code is delivered by the server and could be manipulated.\n\nOnce enable through clients or the web interface, you can create encrypted folders and upload or move files into them.\nThe clients and the web interface will handle the encryption and decryption processes automatically.\n\n⚠️ This comes with some limitations and caveats, as only normal file operations can be handled.\nMeaning that some apps in the web interface do not work with encrypted files.",
     "homepage": "https://github.com/nextcloud/end_to_end_encryption",
     "licenses": [
       "AGPL-3.0-or-later"
     ]
   },
-  "eurooffice": {
-    "hash": "sha256-EqDLQWlL354pqZ1WkGnRXMcRv1QpDviuJNS2aM7quf0=",
-    "url": "https://github.com/nextcloud-releases/eurooffice/releases/download/v11.0.6/eurooffice-v11.0.6.tar.gz",
-    "version": "11.0.6",
-    "description": "The Nextcloud Office app for Nextcloud brings powerful document editing and collaboration tools directly to your Nextcloud environment. With this integration, you can seamlessly create, edit, and co-author text documents, spreadsheets, presentations, and PDFs, as well as build and fill out PDF forms.\n\nCollaborate with your team in real time, make use of Track Changes, version history, comments, integrated chat, and more. Work together on files with federated cloud sharing. Flexible access permissions allow you to control who can view, edit, or comment, ensuring secure role-based collaboration tailored to your needs. Documents can also be protected with watermarks, password settings, and encryption for added security.\n\nThe app offers support for over 50 file formats, including DOCX, XLSX, PPTX, PDF, RTF, TXT, CSV, ODT, ODS, ODP, EPUB, FB2, HTML, HWP, HWPX, Pages, Numbers, Keynote, etc. Seamless desktop and mobile app integration means you'll have access to your Nextcloud files wherever you go.\n\nFurthermore, you can seamlessly connect any AI assistant, including local ones, directly to the editors to work faster and more efficient. This allows you to leverage various AI models for tasks like chatbot interactions, translations, OCR, and more.\n\nWhether you’re working with internal teams or external collaborators, the Nextcloud Office app for Nextcloud enhances productivity, simplifies workflows, and ensures your files remain secure.",
-    "homepage": "https://nextcloud.com/office/",
-    "licenses": [
-      "AGPL-3.0-only"
-    ]
-  },
   "files_automatedtagging": {
-    "hash": "sha256-A9cjrz0sJKMA+LinBiyUWJ5UOgvyfiJ3dLLP2NKBy50=",
-    "url": "https://github.com/nextcloud-releases/files_automatedtagging/releases/download/v4.0.0/files_automatedtagging-v4.0.0.tar.gz",
-    "version": "4.0.0",
+    "hash": "sha256-fnls3hFebX4Yy6q5X5VK0swniKhh6rwt+ZGTda67xG8=",
+    "url": "https://github.com/nextcloud-releases/files_automatedtagging/releases/download/v4.0.1/files_automatedtagging-v4.0.1.tar.gz",
+    "version": "4.0.1",
     "description": "An app for Nextcloud that automatically assigns tags to newly uploaded files based on some conditions.\n\nThe tags can later be used to control retention, file access, automatic script execution and more.\n\n## How it works\nTo define tags, administrators can create and manage a set of rule groups. Each rule group consists of one or more rules combined through operators. Rules can include criteria like file type, size, time and more. A request matches a group if all rules evaluate to true. On uploading a file all defined groups are evaluated and when matching, the given tags are assigned to the file.",
     "homepage": "https://github.com/nextcloud/files_automatedtagging",
     "licenses": [
@@ -210,9 +200,9 @@
     ]
   },
   "guests": {
-    "hash": "sha256-FVsiiFpKecrVqQMYXFPyyIt4zDc+KL2TGpafwx33i/c=",
-    "url": "https://github.com/nextcloud-releases/guests/releases/download/v4.10.0/guests-v4.10.0.tar.gz",
-    "version": "4.10.0",
+    "hash": "sha256-cxlE4ciBr+mCEUaXSqSLyp2b/0JJrXdLa73FCkgGi6c=",
+    "url": "https://github.com/nextcloud-releases/guests/releases/download/v4.10.1/guests-v4.10.1.tar.gz",
+    "version": "4.10.1",
     "description": "👥 Allows for better collaboration with external users by allowing users to create guests account.\n\nGuests accounts can be created from the share menu by entering either the recipients email or name and choosing \"create guest account\", once the share is created the guest user will receive an email notification about the mail with a link to set their password.\n\nGuests users can only access files shared to them and cannot create any files outside of shares, additionally, the apps accessible to guest accounts are whitelisted.",
     "homepage": "https://github.com/nextcloud/guests/",
     "licenses": [
@@ -290,9 +280,9 @@
     ]
   },
   "news": {
-    "hash": "sha256-qurdLAGKotjlhEMJ1cdUroukcGfwb4eg+Cr+WvJX3/g=",
-    "url": "https://github.com/nextcloud/news/releases/download/28.7.0/news.tar.gz",
-    "version": "28.7.0",
+    "hash": "sha256-5R1ADlcStdxl00masnUuifA8UPfPyiXO3g6B25LEuJo=",
+    "url": "https://github.com/nextcloud/news/releases/download/29.0.0/news.tar.gz",
+    "version": "29.0.0",
     "description": "📰 A RSS/Atom Feed reader App for Nextcloud\n\n- 📲 Synchronize your feeds with multiple mobile or desktop [clients](https://nextcloud.github.io/news/clients/)\n- 🔄 Automatic updates of your news feeds\n- 🆓 Free and open source under AGPLv3, no ads or premium functions\n\n**System Cron is currently required for this app to work**\n\nRequirements can be found [here](https://nextcloud.github.io/news/install/#dependencies)\n\nThe Changelog is available [here](https://github.com/nextcloud/news/blob/master/CHANGELOG.md)\n\nCreate a [bug report](https://github.com/nextcloud/news/issues/new/choose)\n\nCreate a [feature request](https://github.com/nextcloud/news/discussions/new)\n\nReport a [feed issue](https://github.com/nextcloud/news/discussions/new)",
     "homepage": "https://github.com/nextcloud/news",
     "licenses": [
@@ -350,9 +340,9 @@
     ]
   },
   "pantry": {
-    "hash": "sha256-kpTn/qYhsCNJEGnE7JhLitJYV/7Dk0qpXdKqP0mNXQI=",
-    "url": "https://github.com/chenasraf/nextcloud-pantry/releases/download/v0.35.1/pantry-v0.35.1.tar.gz",
-    "version": "0.35.1",
+    "hash": "sha256-PboKBw8IrEDKAiBwqQLE4IvD974d73nnZpZDt5s/b5Y=",
+    "url": "https://github.com/chenasraf/nextcloud-pantry/releases/download/v0.37.0/pantry-v0.37.0.tar.gz",
+    "version": "0.37.0",
     "description": "Pantry helps households stay organized in Nextcloud.\n\n- **Houses** group members and their shared data. A person can belong to multiple houses and switch between them freely.\n- **Checklists** support recurring items (e.g. milk every week) that automatically reappear when due. Share lists with the whole household so everyone knows what to pick up.\n- **Shopping mode** turns your lists into a store-by-store trip — pick the lists and the route, check items off as you walk, see which housemates are out shopping, and finish with a priced review that lands in your shopping history.\n- **Barcode scanning** prefills an item from a product's EAN or UPC. Scan with the camera or type the code in, and Pantry looks up the name, category and photo for you to review.\n- **Custom fields** attach your own information to checklist items — an expiry date, an aisle number, a size, a yes/no flag. Define a field once for the house or a single list; date fields can send a reminder before they come due.\n- **Photo boards** let you keep shared reference photos organized in folders — the right brand of dog food, a favorite recipe card, a product label, and so on.\n- **Notes wall** gives the household a lightweight shared space for reminders, pinned messages, and quick notes with customizable colors.\n- **Notifications** keep everyone in the loop when photos are uploaded or notes are added or edited.\n\nAll data is scoped to a house; members only see the houses they belong to.\n\nPantry also has companion apps for mobile, watch and desktop that let you manage your lists, photos and notes on the go and keep everything in sync with your Nextcloud instance.\n\n**Companion apps:** Android ([Google Play](https://play.google.com/store/apps/details?id=dev.casraf.pantry), [F-Droid](https://f-droid.org/en/packages/dev.casraf.pantry/)) | iOS/macOS ([App Store](https://apps.apple.com/us/app/pantry-for-nextcloud/id6762161619)) | Wear OS ([Google Play](https://play.google.com/store/apps/details?id=dev.casraf.pantry)) | [Windows](https://pantry.casraf.dev/docs/getting-started/apps#desktop) | [Linux](https://pantry.casraf.dev/docs/getting-started/apps#desktop)\n\n**Website:** [pantry.casraf.dev](https://pantry.casraf.dev) | **Documentation:** [pantry.casraf.dev/docs](https://pantry.casraf.dev/docs)",
     "homepage": "https://pantry.casraf.dev",
     "licenses": [
@@ -460,9 +450,9 @@
     ]
   },
   "tables": {
-    "hash": "sha256-E12Ax2B74LEfiwRTF1/bkFYBH5iksvcxre5ZqzC1T8M=",
-    "url": "https://github.com/nextcloud-releases/tables/releases/download/v2.3.1/tables-v2.3.1.tar.gz",
-    "version": "2.3.1",
+    "hash": "sha256-KZUycAEFh/yMCpXPq6exZ62vuT0vGgpaieQvLSvhzyg=",
+    "url": "https://github.com/nextcloud-releases/tables/releases/download/v2.3.2/tables-v2.3.2.tar.gz",
+    "version": "2.3.2",
     "description": "Manage data the way you need it.\n\nWith this app you are able to create your own tables with individual columns. You can start with a template or from scratch and add your wanted columns.\nYou can choose from the following column types:\n- Text line or rich text\n- Link to urls or other nextcloud resources\n- Numbers\n- Progress bar\n- Stars rating\n- Yes/No tick\n- Date and/or time\n- (Multi) selection\n- Users, groups and teams\n\nShare your tables and views with users and groups within your cloud.\n\nHave a good time and manage whatever you want.",
     "homepage": "https://github.com/nextcloud/tables",
     "licenses": [
@@ -490,9 +480,9 @@
     ]
   },
   "twofactor_admin": {
-    "hash": "sha256-IkHzIqRBhG6zr+8y5ifrRfsKl9TyMDx7G1JGogbQrDM=",
-    "url": "https://github.com/nextcloud-releases/twofactor_admin/releases/download/v4.12.0/twofactor_admin-v4.12.0.tar.gz",
-    "version": "4.12.0",
+    "hash": "sha256-RUwlQUmKDQrUdUpzOYCSiQH4Fq+iIw23tQjwlXPl3Ws=",
+    "url": "https://github.com/nextcloud-releases/twofactor_admin/releases/download/v4.13.0/twofactor_admin-v4.13.0.tar.gz",
+    "version": "4.13.0",
     "description": "This two-factor auth (2FA) provider for Nextcloud allows admins to generate a one-time\n\t\tcode for users to log into a 2FA protected account. This is helpful in situations where\n\t\tusers have lost access to their other 2FA methods or mandatory 2FA without any previously\n\t\tenabled 2FA provider.",
     "homepage": "",
     "licenses": [
@@ -558,5 +548,15 @@
     "licenses": [
       "agpl"
     ]
+  },
+  "eurooffice": {
+    "hash": "sha256-EqDLQWlL354pqZ1WkGnRXMcRv1QpDviuJNS2aM7quf0=",
+    "url": "https://github.com/nextcloud-releases/eurooffice/releases/download/v11.0.6/eurooffice-v11.0.6.tar.gz",
+    "version": "11.0.6",
+    "description": "The Nextcloud Office app for Nextcloud brings powerful document editing and collaboration tools directly to your Nextcloud environment. With this integration, you can seamlessly create, edit, and co-author text documents, spreadsheets, presentations, and PDFs, as well as build and fill out PDF forms.\n\nCollaborate with your team in real time, make use of Track Changes, version history, comments, integrated chat, and more. Work together on files with federated cloud sharing. Flexible access permissions allow you to control who can view, edit, or comment, ensuring secure role-based collaboration tailored to your needs. Documents can also be protected with watermarks, password settings, and encryption for added security.\n\nThe app offers support for over 50 file formats, including DOCX, XLSX, PPTX, PDF, RTF, TXT, CSV, ODT, ODS, ODP, EPUB, FB2, HTML, HWP, HWPX, Pages, Numbers, Keynote, etc. Seamless desktop and mobile app integration means you'll have access to your Nextcloud files wherever you go.\n\nFurthermore, you can seamlessly connect any AI assistant, including local ones, directly to the editors to work faster and more efficient. This allows you to leverage various AI models for tasks like chatbot interactions, translations, OCR, and more.\n\nWhether you’re working with internal teams or external collaborators, the Nextcloud Office app for Nextcloud enhances productivity, simplifies workflows, and ensures your files remain secure.",
+    "homepage": "https://nextcloud.com/office/",
+    "licenses": [
+      "AGPL-3.0-only"
+    ]
   }
 }
diff --git a/pkgs/servers/nextcloud/packages/34.json b/pkgs/servers/nextcloud/packages/34.json
index b4fc156879f3..50032f6ca2f7 100644
--- a/pkgs/servers/nextcloud/packages/34.json
+++ b/pkgs/servers/nextcloud/packages/34.json
@@ -70,9 +70,9 @@
     ]
   },
   "cookbook": {
-    "hash": "sha256-g1xXY7yaUTSZcXC7sXEbhTVZHXMdZlWSCMX8N3+FsYw=",
-    "url": "https://github.com/nextcloud/cookbook/releases/download/v0.11.11/cookbook.tar.gz",
-    "version": "0.11.11",
+    "hash": "sha256-gkOjTJXMp0szr497tGS1dIfSp3RzBt0grYTzWAmSSa8=",
+    "url": "https://github.com/nextcloud/cookbook/releases/download/v0.11.12/cookbook.tar.gz",
+    "version": "0.11.12",
     "description": "A library for all your recipes. It uses JSON files following the schema.org recipe format. To add a recipe to the collection, you can paste in the URL of the recipe, and the provided web page will be parsed and downloaded to whichever folder you specify in the app settings.",
     "homepage": "https://github.com/nextcloud/cookbook/",
     "licenses": [
@@ -120,29 +120,19 @@
     ]
   },
   "end_to_end_encryption": {
-    "hash": "sha256-GZCGN5gPf/kJEHYexjzXO+vHBza+ASOznz3AmUjzcn0=",
-    "url": "https://github.com/nextcloud-releases/end_to_end_encryption/releases/download/v2.4.0/end_to_end_encryption-v2.4.0.tar.gz",
-    "version": "2.4.0",
+    "hash": "sha256-nyrR9CepIruM7dGtnUU+/u37JpSJXEtHEgIaf2idedY=",
+    "url": "https://github.com/nextcloud-releases/end_to_end_encryption/releases/download/v2.5.0/end_to_end_encryption-v2.5.0.tar.gz",
+    "version": "2.5.0",
     "description": "## **End-to-End Encryption**\n\n### For End Users\n\n**Protect your most sensitive files with strong encryption.**\n\nThe End-to-End Encryption app gives you complete control over your data privacy.\nWith this app, you can encrypt specific folders so that only you (and those you trust) can access their contents.\nYour files are encrypted on your device before they reach the server, ensuring that no one—not even the server administrator—can read them.\n\n**Benefits:**\n- 🔒 **True privacy**: Files are encrypted on your device and can only be decrypted by you\n- 📱 **Works across all platforms**: Fully supported on desktop, Android, iOS clients, and as you wish even in the browser\n- 🎯 **Selective encryption**: Choose which folders to encrypt\n- 🛡️ **Secure sharing**: Share encrypted files with other users or even secure public upload using the encrypted file drop\n\n---\n\n### For Administrators\n\n**Enterprise-ready end-to-end encryption infrastructure for your Nextcloud instance.**\n\nThis app provides all the necessary server-side APIs and infrastructure to enable End-to-End encryption (E2EE) for your users.\nIt ensures that encrypted data remains secure throughout its lifecycle on your server.\n\n**Technical highlights:**\n- 🔐 **Complete API suite**: Provides all client-side APIs needed for E2EE implementation\n- 🔒 **Secure FileDrop integration**: Enables secure file sharing with encryption\n- 🛡️ **Zero-knowledge architecture**: Server never has access to encryption keys\n- ⚙️ **Group restrictions**: Limit app usage to specific user groups if needed\n- 🔄 **Background job management**: Automatic rollback handling for failed operations\n\n### Setup\nThis application provides the server-side infrastructure for end-to-end encryption, but it requires client support to function.\nTo enable end-to-end encryption, users will need to install the corresponding client-side app on their devices (desktop, Android, iOS) or use the web client.\n\nUsing the web interface, after enabling it in the personal settings, allows you to encrypt files and folders directly in the browser,\nproviding a seamless experience without needing additional software. But also requires some kind of trust in the server as the code is delivered by the server and could be manipulated.\n\nOnce enable through clients or the web interface, you can create encrypted folders and upload or move files into them.\nThe clients and the web interface will handle the encryption and decryption processes automatically.\n\n⚠️ This comes with some limitations and caveats, as only normal file operations can be handled.\nMeaning that some apps in the web interface do not work with encrypted files.",
     "homepage": "https://github.com/nextcloud/end_to_end_encryption",
     "licenses": [
       "AGPL-3.0-or-later"
     ]
   },
-  "eurooffice": {
-    "hash": "sha256-EqDLQWlL354pqZ1WkGnRXMcRv1QpDviuJNS2aM7quf0=",
-    "url": "https://github.com/nextcloud-releases/eurooffice/releases/download/v11.0.6/eurooffice-v11.0.6.tar.gz",
-    "version": "11.0.6",
-    "description": "The Nextcloud Office app for Nextcloud brings powerful document editing and collaboration tools directly to your Nextcloud environment. With this integration, you can seamlessly create, edit, and co-author text documents, spreadsheets, presentations, and PDFs, as well as build and fill out PDF forms.\n\nCollaborate with your team in real time, make use of Track Changes, version history, comments, integrated chat, and more. Work together on files with federated cloud sharing. Flexible access permissions allow you to control who can view, edit, or comment, ensuring secure role-based collaboration tailored to your needs. Documents can also be protected with watermarks, password settings, and encryption for added security.\n\nThe app offers support for over 50 file formats, including DOCX, XLSX, PPTX, PDF, RTF, TXT, CSV, ODT, ODS, ODP, EPUB, FB2, HTML, HWP, HWPX, Pages, Numbers, Keynote, etc. Seamless desktop and mobile app integration means you'll have access to your Nextcloud files wherever you go.\n\nFurthermore, you can seamlessly connect any AI assistant, including local ones, directly to the editors to work faster and more efficient. This allows you to leverage various AI models for tasks like chatbot interactions, translations, OCR, and more.\n\nWhether you’re working with internal teams or external collaborators, the Nextcloud Office app for Nextcloud enhances productivity, simplifies workflows, and ensures your files remain secure.",
-    "homepage": "https://nextcloud.com/office/",
-    "licenses": [
-      "AGPL-3.0-only"
-    ]
-  },
   "files_automatedtagging": {
-    "hash": "sha256-3lsRT8oZ4lP1Kngl8E47rc/7FJmiaXv/x3BfGMfHcC8=",
-    "url": "https://github.com/nextcloud-releases/files_automatedtagging/releases/download/v5.0.0/files_automatedtagging-v5.0.0.tar.gz",
-    "version": "5.0.0",
+    "hash": "sha256-Qwo2Wa/+ofWtojTukvyEzI0Rh9KZPmUqTTWO00+ElpE=",
+    "url": "https://github.com/nextcloud-releases/files_automatedtagging/releases/download/v5.0.1/files_automatedtagging-v5.0.1.tar.gz",
+    "version": "5.0.1",
     "description": "An app for Nextcloud that automatically assigns tags to newly uploaded files based on some conditions.\n\nThe tags can later be used to control retention, file access, automatic script execution and more.\n\n## How it works\nTo define tags, administrators can create and manage a set of rule groups. Each rule group consists of one or more rules combined through operators. Rules can include criteria like file type, size, time and more. A request matches a group if all rules evaluate to true. On uploading a file all defined groups are evaluated and when matching, the given tags are assigned to the file.",
     "homepage": "https://github.com/nextcloud/files_automatedtagging",
     "licenses": [
@@ -210,9 +200,9 @@
     ]
   },
   "guests": {
-    "hash": "sha256-FVsiiFpKecrVqQMYXFPyyIt4zDc+KL2TGpafwx33i/c=",
-    "url": "https://github.com/nextcloud-releases/guests/releases/download/v4.10.0/guests-v4.10.0.tar.gz",
-    "version": "4.10.0",
+    "hash": "sha256-cxlE4ciBr+mCEUaXSqSLyp2b/0JJrXdLa73FCkgGi6c=",
+    "url": "https://github.com/nextcloud-releases/guests/releases/download/v4.10.1/guests-v4.10.1.tar.gz",
+    "version": "4.10.1",
     "description": "👥 Allows for better collaboration with external users by allowing users to create guests account.\n\nGuests accounts can be created from the share menu by entering either the recipients email or name and choosing \"create guest account\", once the share is created the guest user will receive an email notification about the mail with a link to set their password.\n\nGuests users can only access files shared to them and cannot create any files outside of shares, additionally, the apps accessible to guest accounts are whitelisted.",
     "homepage": "https://github.com/nextcloud/guests/",
     "licenses": [
@@ -290,9 +280,9 @@
     ]
   },
   "news": {
-    "hash": "sha256-qurdLAGKotjlhEMJ1cdUroukcGfwb4eg+Cr+WvJX3/g=",
-    "url": "https://github.com/nextcloud/news/releases/download/28.7.0/news.tar.gz",
-    "version": "28.7.0",
+    "hash": "sha256-5R1ADlcStdxl00masnUuifA8UPfPyiXO3g6B25LEuJo=",
+    "url": "https://github.com/nextcloud/news/releases/download/29.0.0/news.tar.gz",
+    "version": "29.0.0",
     "description": "📰 A RSS/Atom Feed reader App for Nextcloud\n\n- 📲 Synchronize your feeds with multiple mobile or desktop [clients](https://nextcloud.github.io/news/clients/)\n- 🔄 Automatic updates of your news feeds\n- 🆓 Free and open source under AGPLv3, no ads or premium functions\n\n**System Cron is currently required for this app to work**\n\nRequirements can be found [here](https://nextcloud.github.io/news/install/#dependencies)\n\nThe Changelog is available [here](https://github.com/nextcloud/news/blob/master/CHANGELOG.md)\n\nCreate a [bug report](https://github.com/nextcloud/news/issues/new/choose)\n\nCreate a [feature request](https://github.com/nextcloud/news/discussions/new)\n\nReport a [feed issue](https://github.com/nextcloud/news/discussions/new)",
     "homepage": "https://github.com/nextcloud/news",
     "licenses": [
@@ -350,9 +340,9 @@
     ]
   },
   "pantry": {
-    "hash": "sha256-kpTn/qYhsCNJEGnE7JhLitJYV/7Dk0qpXdKqP0mNXQI=",
-    "url": "https://github.com/chenasraf/nextcloud-pantry/releases/download/v0.35.1/pantry-v0.35.1.tar.gz",
-    "version": "0.35.1",
+    "hash": "sha256-PboKBw8IrEDKAiBwqQLE4IvD974d73nnZpZDt5s/b5Y=",
+    "url": "https://github.com/chenasraf/nextcloud-pantry/releases/download/v0.37.0/pantry-v0.37.0.tar.gz",
+    "version": "0.37.0",
     "description": "Pantry helps households stay organized in Nextcloud.\n\n- **Houses** group members and their shared data. A person can belong to multiple houses and switch between them freely.\n- **Checklists** support recurring items (e.g. milk every week) that automatically reappear when due. Share lists with the whole household so everyone knows what to pick up.\n- **Shopping mode** turns your lists into a store-by-store trip — pick the lists and the route, check items off as you walk, see which housemates are out shopping, and finish with a priced review that lands in your shopping history.\n- **Barcode scanning** prefills an item from a product's EAN or UPC. Scan with the camera or type the code in, and Pantry looks up the name, category and photo for you to review.\n- **Custom fields** attach your own information to checklist items — an expiry date, an aisle number, a size, a yes/no flag. Define a field once for the house or a single list; date fields can send a reminder before they come due.\n- **Photo boards** let you keep shared reference photos organized in folders — the right brand of dog food, a favorite recipe card, a product label, and so on.\n- **Notes wall** gives the household a lightweight shared space for reminders, pinned messages, and quick notes with customizable colors.\n- **Notifications** keep everyone in the loop when photos are uploaded or notes are added or edited.\n\nAll data is scoped to a house; members only see the houses they belong to.\n\nPantry also has companion apps for mobile, watch and desktop that let you manage your lists, photos and notes on the go and keep everything in sync with your Nextcloud instance.\n\n**Companion apps:** Android ([Google Play](https://play.google.com/store/apps/details?id=dev.casraf.pantry), [F-Droid](https://f-droid.org/en/packages/dev.casraf.pantry/)) | iOS/macOS ([App Store](https://apps.apple.com/us/app/pantry-for-nextcloud/id6762161619)) | Wear OS ([Google Play](https://play.google.com/store/apps/details?id=dev.casraf.pantry)) | [Windows](https://pantry.casraf.dev/docs/getting-started/apps#desktop) | [Linux](https://pantry.casraf.dev/docs/getting-started/apps#desktop)\n\n**Website:** [pantry.casraf.dev](https://pantry.casraf.dev) | **Documentation:** [pantry.casraf.dev/docs](https://pantry.casraf.dev/docs)",
     "homepage": "https://pantry.casraf.dev",
     "licenses": [
@@ -460,9 +450,9 @@
     ]
   },
   "tables": {
-    "hash": "sha256-E12Ax2B74LEfiwRTF1/bkFYBH5iksvcxre5ZqzC1T8M=",
-    "url": "https://github.com/nextcloud-releases/tables/releases/download/v2.3.1/tables-v2.3.1.tar.gz",
-    "version": "2.3.1",
+    "hash": "sha256-KZUycAEFh/yMCpXPq6exZ62vuT0vGgpaieQvLSvhzyg=",
+    "url": "https://github.com/nextcloud-releases/tables/releases/download/v2.3.2/tables-v2.3.2.tar.gz",
+    "version": "2.3.2",
     "description": "Manage data the way you need it.\n\nWith this app you are able to create your own tables with individual columns. You can start with a template or from scratch and add your wanted columns.\nYou can choose from the following column types:\n- Text line or rich text\n- Link to urls or other nextcloud resources\n- Numbers\n- Progress bar\n- Stars rating\n- Yes/No tick\n- Date and/or time\n- (Multi) selection\n- Users, groups and teams\n\nShare your tables and views with users and groups within your cloud.\n\nHave a good time and manage whatever you want.",
     "homepage": "https://github.com/nextcloud/tables",
     "licenses": [
@@ -490,9 +480,9 @@
     ]
   },
   "twofactor_admin": {
-    "hash": "sha256-IkHzIqRBhG6zr+8y5ifrRfsKl9TyMDx7G1JGogbQrDM=",
-    "url": "https://github.com/nextcloud-releases/twofactor_admin/releases/download/v4.12.0/twofactor_admin-v4.12.0.tar.gz",
-    "version": "4.12.0",
+    "hash": "sha256-RUwlQUmKDQrUdUpzOYCSiQH4Fq+iIw23tQjwlXPl3Ws=",
+    "url": "https://github.com/nextcloud-releases/twofactor_admin/releases/download/v4.13.0/twofactor_admin-v4.13.0.tar.gz",
+    "version": "4.13.0",
     "description": "This two-factor auth (2FA) provider for Nextcloud allows admins to generate a one-time\n\t\tcode for users to log into a 2FA protected account. This is helpful in situations where\n\t\tusers have lost access to their other 2FA methods or mandatory 2FA without any previously\n\t\tenabled 2FA provider.",
     "homepage": "",
     "licenses": [
@@ -558,5 +548,15 @@
     "licenses": [
       "agpl"
     ]
+  },
+  "eurooffice": {
+    "hash": "sha256-EqDLQWlL354pqZ1WkGnRXMcRv1QpDviuJNS2aM7quf0=",
+    "url": "https://github.com/nextcloud-releases/eurooffice/releases/download/v11.0.6/eurooffice-v11.0.6.tar.gz",
+    "version": "11.0.6",
+    "description": "The Nextcloud Office app for Nextcloud brings powerful document editing and collaboration tools directly to your Nextcloud environment. With this integration, you can seamlessly create, edit, and co-author text documents, spreadsheets, presentations, and PDFs, as well as build and fill out PDF forms.\n\nCollaborate with your team in real time, make use of Track Changes, version history, comments, integrated chat, and more. Work together on files with federated cloud sharing. Flexible access permissions allow you to control who can view, edit, or comment, ensuring secure role-based collaboration tailored to your needs. Documents can also be protected with watermarks, password settings, and encryption for added security.\n\nThe app offers support for over 50 file formats, including DOCX, XLSX, PPTX, PDF, RTF, TXT, CSV, ODT, ODS, ODP, EPUB, FB2, HTML, HWP, HWPX, Pages, Numbers, Keynote, etc. Seamless desktop and mobile app integration means you'll have access to your Nextcloud files wherever you go.\n\nFurthermore, you can seamlessly connect any AI assistant, including local ones, directly to the editors to work faster and more efficient. This allows you to leverage various AI models for tasks like chatbot interactions, translations, OCR, and more.\n\nWhether you’re working with internal teams or external collaborators, the Nextcloud Office app for Nextcloud enhances productivity, simplifies workflows, and ensures your files remain secure.",
+    "homepage": "https://nextcloud.com/office/",
+    "licenses": [
+      "AGPL-3.0-only"
+    ]
   }
 }
diff --git a/pkgs/servers/nextcloud/packages/35.json b/pkgs/servers/nextcloud/packages/35.json
index a43bafadf052..fac3a20b1b76 100644
--- a/pkgs/servers/nextcloud/packages/35.json
+++ b/pkgs/servers/nextcloud/packages/35.json
@@ -70,9 +70,9 @@
     ]
   },
   "cookbook": {
-    "hash": "sha256-g1xXY7yaUTSZcXC7sXEbhTVZHXMdZlWSCMX8N3+FsYw=",
-    "url": "https://github.com/nextcloud/cookbook/releases/download/v0.11.11/cookbook.tar.gz",
-    "version": "0.11.11",
+    "hash": "sha256-gkOjTJXMp0szr497tGS1dIfSp3RzBt0grYTzWAmSSa8=",
+    "url": "https://github.com/nextcloud/cookbook/releases/download/v0.11.12/cookbook.tar.gz",
+    "version": "0.11.12",
     "description": "A library for all your recipes. It uses JSON files following the schema.org recipe format. To add a recipe to the collection, you can paste in the URL of the recipe, and the provided web page will be parsed and downloaded to whichever folder you specify in the app settings.",
     "homepage": "https://github.com/nextcloud/cookbook/",
     "licenses": [
@@ -120,29 +120,19 @@
     ]
   },
   "end_to_end_encryption": {
-    "hash": "sha256-GZCGN5gPf/kJEHYexjzXO+vHBza+ASOznz3AmUjzcn0=",
-    "url": "https://github.com/nextcloud-releases/end_to_end_encryption/releases/download/v2.4.0/end_to_end_encryption-v2.4.0.tar.gz",
-    "version": "2.4.0",
+    "hash": "sha256-nyrR9CepIruM7dGtnUU+/u37JpSJXEtHEgIaf2idedY=",
+    "url": "https://github.com/nextcloud-releases/end_to_end_encryption/releases/download/v2.5.0/end_to_end_encryption-v2.5.0.tar.gz",
+    "version": "2.5.0",
     "description": "## **End-to-End Encryption**\n\n### For End Users\n\n**Protect your most sensitive files with strong encryption.**\n\nThe End-to-End Encryption app gives you complete control over your data privacy.\nWith this app, you can encrypt specific folders so that only you (and those you trust) can access their contents.\nYour files are encrypted on your device before they reach the server, ensuring that no one—not even the server administrator—can read them.\n\n**Benefits:**\n- 🔒 **True privacy**: Files are encrypted on your device and can only be decrypted by you\n- 📱 **Works across all platforms**: Fully supported on desktop, Android, iOS clients, and as you wish even in the browser\n- 🎯 **Selective encryption**: Choose which folders to encrypt\n- 🛡️ **Secure sharing**: Share encrypted files with other users or even secure public upload using the encrypted file drop\n\n---\n\n### For Administrators\n\n**Enterprise-ready end-to-end encryption infrastructure for your Nextcloud instance.**\n\nThis app provides all the necessary server-side APIs and infrastructure to enable End-to-End encryption (E2EE) for your users.\nIt ensures that encrypted data remains secure throughout its lifecycle on your server.\n\n**Technical highlights:**\n- 🔐 **Complete API suite**: Provides all client-side APIs needed for E2EE implementation\n- 🔒 **Secure FileDrop integration**: Enables secure file sharing with encryption\n- 🛡️ **Zero-knowledge architecture**: Server never has access to encryption keys\n- ⚙️ **Group restrictions**: Limit app usage to specific user groups if needed\n- 🔄 **Background job management**: Automatic rollback handling for failed operations\n\n### Setup\nThis application provides the server-side infrastructure for end-to-end encryption, but it requires client support to function.\nTo enable end-to-end encryption, users will need to install the corresponding client-side app on their devices (desktop, Android, iOS) or use the web client.\n\nUsing the web interface, after enabling it in the personal settings, allows you to encrypt files and folders directly in the browser,\nproviding a seamless experience without needing additional software. But also requires some kind of trust in the server as the code is delivered by the server and could be manipulated.\n\nOnce enable through clients or the web interface, you can create encrypted folders and upload or move files into them.\nThe clients and the web interface will handle the encryption and decryption processes automatically.\n\n⚠️ This comes with some limitations and caveats, as only normal file operations can be handled.\nMeaning that some apps in the web interface do not work with encrypted files.",
     "homepage": "https://github.com/nextcloud/end_to_end_encryption",
     "licenses": [
       "AGPL-3.0-or-later"
     ]
   },
-  "eurooffice": {
-    "hash": "sha256-EqDLQWlL354pqZ1WkGnRXMcRv1QpDviuJNS2aM7quf0=",
-    "url": "https://github.com/nextcloud-releases/eurooffice/releases/download/v11.0.6/eurooffice-v11.0.6.tar.gz",
-    "version": "11.0.6",
-    "description": "The Nextcloud Office app for Nextcloud brings powerful document editing and collaboration tools directly to your Nextcloud environment. With this integration, you can seamlessly create, edit, and co-author text documents, spreadsheets, presentations, and PDFs, as well as build and fill out PDF forms.\n\nCollaborate with your team in real time, make use of Track Changes, version history, comments, integrated chat, and more. Work together on files with federated cloud sharing. Flexible access permissions allow you to control who can view, edit, or comment, ensuring secure role-based collaboration tailored to your needs. Documents can also be protected with watermarks, password settings, and encryption for added security.\n\nThe app offers support for over 50 file formats, including DOCX, XLSX, PPTX, PDF, RTF, TXT, CSV, ODT, ODS, ODP, EPUB, FB2, HTML, HWP, HWPX, Pages, Numbers, Keynote, etc. Seamless desktop and mobile app integration means you'll have access to your Nextcloud files wherever you go.\n\nFurthermore, you can seamlessly connect any AI assistant, including local ones, directly to the editors to work faster and more efficient. This allows you to leverage various AI models for tasks like chatbot interactions, translations, OCR, and more.\n\nWhether you’re working with internal teams or external collaborators, the Nextcloud Office app for Nextcloud enhances productivity, simplifies workflows, and ensures your files remain secure.",
-    "homepage": "https://nextcloud.com/office/",
-    "licenses": [
-      "AGPL-3.0-only"
-    ]
-  },
   "files_automatedtagging": {
-    "hash": "sha256-r3p7EcsSiTxXiB5fgsSlsaj+Qt5Wcp/WDAIVNHmkcGw=",
-    "url": "https://github.com/nextcloud-releases/files_automatedtagging/releases/download/v6.0.0/files_automatedtagging-v6.0.0.tar.gz",
-    "version": "6.0.0",
+    "hash": "sha256-Hg86hrRL55oNunpquU8hkkThS3E19zH3T9tLQ0TQ9Ik=",
+    "url": "https://github.com/nextcloud-releases/files_automatedtagging/releases/download/v6.0.1/files_automatedtagging-v6.0.1.tar.gz",
+    "version": "6.0.1",
     "description": "An app for Nextcloud that automatically assigns tags to newly uploaded files based on some conditions.\n\nThe tags can later be used to control retention, file access, automatic script execution and more.\n\n## How it works\nTo define tags, administrators can create and manage a set of rule groups. Each rule group consists of one or more rules combined through operators. Rules can include criteria like file type, size, time and more. A request matches a group if all rules evaluate to true. On uploading a file all defined groups are evaluated and when matching, the given tags are assigned to the file.",
     "homepage": "https://github.com/nextcloud/files_automatedtagging",
     "licenses": [
@@ -210,9 +200,9 @@
     ]
   },
   "guests": {
-    "hash": "sha256-FVsiiFpKecrVqQMYXFPyyIt4zDc+KL2TGpafwx33i/c=",
-    "url": "https://github.com/nextcloud-releases/guests/releases/download/v4.10.0/guests-v4.10.0.tar.gz",
-    "version": "4.10.0",
+    "hash": "sha256-cxlE4ciBr+mCEUaXSqSLyp2b/0JJrXdLa73FCkgGi6c=",
+    "url": "https://github.com/nextcloud-releases/guests/releases/download/v4.10.1/guests-v4.10.1.tar.gz",
+    "version": "4.10.1",
     "description": "👥 Allows for better collaboration with external users by allowing users to create guests account.\n\nGuests accounts can be created from the share menu by entering either the recipients email or name and choosing \"create guest account\", once the share is created the guest user will receive an email notification about the mail with a link to set their password.\n\nGuests users can only access files shared to them and cannot create any files outside of shares, additionally, the apps accessible to guest accounts are whitelisted.",
     "homepage": "https://github.com/nextcloud/guests/",
     "licenses": [
@@ -289,6 +279,16 @@
       "agpl"
     ]
   },
+  "news": {
+    "hash": "sha256-5R1ADlcStdxl00masnUuifA8UPfPyiXO3g6B25LEuJo=",
+    "url": "https://github.com/nextcloud/news/releases/download/29.0.0/news.tar.gz",
+    "version": "29.0.0",
+    "description": "📰 A RSS/Atom Feed reader App for Nextcloud\n\n- 📲 Synchronize your feeds with multiple mobile or desktop [clients](https://nextcloud.github.io/news/clients/)\n- 🔄 Automatic updates of your news feeds\n- 🆓 Free and open source under AGPLv3, no ads or premium functions\n\n**System Cron is currently required for this app to work**\n\nRequirements can be found [here](https://nextcloud.github.io/news/install/#dependencies)\n\nThe Changelog is available [here](https://github.com/nextcloud/news/blob/master/CHANGELOG.md)\n\nCreate a [bug report](https://github.com/nextcloud/news/issues/new/choose)\n\nCreate a [feature request](https://github.com/nextcloud/news/discussions/new)\n\nReport a [feed issue](https://github.com/nextcloud/news/discussions/new)",
+    "homepage": "https://github.com/nextcloud/news",
+    "licenses": [
+      "agpl"
+    ]
+  },
   "nextpod": {
     "hash": "sha256-wgW0X2j2Cv5rp/OFa0xsuiYuE1TJr/+ooED48JcsAvo=",
     "url": "https://github.com/pbek/nextcloud-nextpod/releases/download/v0.7.12/nextpod-nc.tar.gz",
@@ -340,9 +340,9 @@
     ]
   },
   "pantry": {
-    "hash": "sha256-kpTn/qYhsCNJEGnE7JhLitJYV/7Dk0qpXdKqP0mNXQI=",
-    "url": "https://github.com/chenasraf/nextcloud-pantry/releases/download/v0.35.1/pantry-v0.35.1.tar.gz",
-    "version": "0.35.1",
+    "hash": "sha256-PboKBw8IrEDKAiBwqQLE4IvD974d73nnZpZDt5s/b5Y=",
+    "url": "https://github.com/chenasraf/nextcloud-pantry/releases/download/v0.37.0/pantry-v0.37.0.tar.gz",
+    "version": "0.37.0",
     "description": "Pantry helps households stay organized in Nextcloud.\n\n- **Houses** group members and their shared data. A person can belong to multiple houses and switch between them freely.\n- **Checklists** support recurring items (e.g. milk every week) that automatically reappear when due. Share lists with the whole household so everyone knows what to pick up.\n- **Shopping mode** turns your lists into a store-by-store trip — pick the lists and the route, check items off as you walk, see which housemates are out shopping, and finish with a priced review that lands in your shopping history.\n- **Barcode scanning** prefills an item from a product's EAN or UPC. Scan with the camera or type the code in, and Pantry looks up the name, category and photo for you to review.\n- **Custom fields** attach your own information to checklist items — an expiry date, an aisle number, a size, a yes/no flag. Define a field once for the house or a single list; date fields can send a reminder before they come due.\n- **Photo boards** let you keep shared reference photos organized in folders — the right brand of dog food, a favorite recipe card, a product label, and so on.\n- **Notes wall** gives the household a lightweight shared space for reminders, pinned messages, and quick notes with customizable colors.\n- **Notifications** keep everyone in the loop when photos are uploaded or notes are added or edited.\n\nAll data is scoped to a house; members only see the houses they belong to.\n\nPantry also has companion apps for mobile, watch and desktop that let you manage your lists, photos and notes on the go and keep everything in sync with your Nextcloud instance.\n\n**Companion apps:** Android ([Google Play](https://play.google.com/store/apps/details?id=dev.casraf.pantry), [F-Droid](https://f-droid.org/en/packages/dev.casraf.pantry/)) | iOS/macOS ([App Store](https://apps.apple.com/us/app/pantry-for-nextcloud/id6762161619)) | Wear OS ([Google Play](https://play.google.com/store/apps/details?id=dev.casraf.pantry)) | [Windows](https://pantry.casraf.dev/docs/getting-started/apps#desktop) | [Linux](https://pantry.casraf.dev/docs/getting-started/apps#desktop)\n\n**Website:** [pantry.casraf.dev](https://pantry.casraf.dev) | **Documentation:** [pantry.casraf.dev/docs](https://pantry.casraf.dev/docs)",
     "homepage": "https://pantry.casraf.dev",
     "licenses": [
@@ -450,9 +450,9 @@
     ]
   },
   "tables": {
-    "hash": "sha256-E12Ax2B74LEfiwRTF1/bkFYBH5iksvcxre5ZqzC1T8M=",
-    "url": "https://github.com/nextcloud-releases/tables/releases/download/v2.3.1/tables-v2.3.1.tar.gz",
-    "version": "2.3.1",
+    "hash": "sha256-KZUycAEFh/yMCpXPq6exZ62vuT0vGgpaieQvLSvhzyg=",
+    "url": "https://github.com/nextcloud-releases/tables/releases/download/v2.3.2/tables-v2.3.2.tar.gz",
+    "version": "2.3.2",
     "description": "Manage data the way you need it.\n\nWith this app you are able to create your own tables with individual columns. You can start with a template or from scratch and add your wanted columns.\nYou can choose from the following column types:\n- Text line or rich text\n- Link to urls or other nextcloud resources\n- Numbers\n- Progress bar\n- Stars rating\n- Yes/No tick\n- Date and/or time\n- (Multi) selection\n- Users, groups and teams\n\nShare your tables and views with users and groups within your cloud.\n\nHave a good time and manage whatever you want.",
     "homepage": "https://github.com/nextcloud/tables",
     "licenses": [
@@ -479,6 +479,16 @@
       "agpl"
     ]
   },
+  "twofactor_admin": {
+    "hash": "sha256-RUwlQUmKDQrUdUpzOYCSiQH4Fq+iIw23tQjwlXPl3Ws=",
+    "url": "https://github.com/nextcloud-releases/twofactor_admin/releases/download/v4.13.0/twofactor_admin-v4.13.0.tar.gz",
+    "version": "4.13.0",
+    "description": "This two-factor auth (2FA) provider for Nextcloud allows admins to generate a one-time\n\t\tcode for users to log into a 2FA protected account. This is helpful in situations where\n\t\tusers have lost access to their other 2FA methods or mandatory 2FA without any previously\n\t\tenabled 2FA provider.",
+    "homepage": "",
+    "licenses": [
+      "agpl"
+    ]
+  },
   "twofactor_webauthn": {
     "hash": "sha256-fqNB9gtJAuW4LjQhZ7ESN6ZMyba/lYRHwNMOtVf0avg=",
     "url": "https://github.com/nextcloud-releases/twofactor_webauthn/releases/download/v2.7.1/twofactor_webauthn-v2.7.1.tar.gz",
@@ -538,5 +548,15 @@
     "licenses": [
       "agpl"
     ]
+  },
+  "eurooffice": {
+    "hash": "sha256-EqDLQWlL354pqZ1WkGnRXMcRv1QpDviuJNS2aM7quf0=",
+    "url": "https://github.com/nextcloud-releases/eurooffice/releases/download/v11.0.6/eurooffice-v11.0.6.tar.gz",
+    "version": "11.0.6",
+    "description": "The Nextcloud Office app for Nextcloud brings powerful document editing and collaboration tools directly to your Nextcloud environment. With this integration, you can seamlessly create, edit, and co-author text documents, spreadsheets, presentations, and PDFs, as well as build and fill out PDF forms.\n\nCollaborate with your team in real time, make use of Track Changes, version history, comments, integrated chat, and more. Work together on files with federated cloud sharing. Flexible access permissions allow you to control who can view, edit, or comment, ensuring secure role-based collaboration tailored to your needs. Documents can also be protected with watermarks, password settings, and encryption for added security.\n\nThe app offers support for over 50 file formats, including DOCX, XLSX, PPTX, PDF, RTF, TXT, CSV, ODT, ODS, ODP, EPUB, FB2, HTML, HWP, HWPX, Pages, Numbers, Keynote, etc. Seamless desktop and mobile app integration means you'll have access to your Nextcloud files wherever you go.\n\nFurthermore, you can seamlessly connect any AI assistant, including local ones, directly to the editors to work faster and more efficient. This allows you to leverage various AI models for tasks like chatbot interactions, translations, OCR, and more.\n\nWhether you’re working with internal teams or external collaborators, the Nextcloud Office app for Nextcloud enhances productivity, simplifies workflows, and ensures your files remain secure.",
+    "homepage": "https://nextcloud.com/office/",
+    "licenses": [
+      "AGPL-3.0-only"
+    ]
   }
 }
