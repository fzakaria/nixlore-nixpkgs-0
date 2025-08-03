From: "Oliver Smith" <ollieparanoid@postmarketos.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 068/100] [mobile] rename default_pin -> user_pass
Date: Sun, 03 Aug 2025 13:22:30 +0000
Message-ID: <430636.patch.e2910edd08ba@nixpkgs.nixlore.dev>
In-Reply-To: <430636@nixpkgs.nixlore.dev>
References: <430636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430636/commits/e2910edd08bad5bd1b705bc93c5c3bee7d6efeaa
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Prepare to add a config option to allow non-numeric passwords, by giving
the existing default_pin screen the more generic name user_pass.
Adjust the title of the screen too.

"default" in the file name was referring to configuring the default
user's PIN/password as opposed to the SSH user. However, I think
replacing it with "user" makes it more intuitive.
---
 .../src/modules/mobile/default_pin.qml        | 95 -------------------
 .../src/modules/mobile/mobile.qml             | 10 +-
 .../src/modules/mobile/mobile.qrc             |  2 +-
 .../src/modules/mobile/user_pass.qml          | 95 +++++++++++++++++++
 4 files changed, 101 insertions(+), 101 deletions(-)
 delete mode 100644 pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/default_pin.qml
 create mode 100644 pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/user_pass.qml

diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/default_pin.qml b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/default_pin.qml
deleted file mode 100644
index f8e8487c4498..000000000000
--- a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/default_pin.qml
+++ /dev/null
@@ -1,95 +0,0 @@
-/* SPDX-FileCopyrightText: 2020 Oliver Smith <ollieparanoid@postmarketos.org>
- * SPDX-License-Identifier: GPL-3.0-or-later */
-import io.calamares.core 1.0
-import io.calamares.ui 1.0
-
-import QtQuick 2.10
-import QtQuick.Controls 2.10
-import QtQuick.Layouts 1.3
-import org.kde.kirigami 2.7 as Kirigami
-import QtGraphicalEffects 1.0
-import QtQuick.Window 2.3
-import QtQuick.VirtualKeyboard 2.1
-
-Item {
-    anchors.left: parent.left
-    anchors.top: parent.top
-    anchors.right: parent.right
-    width: parent.width
-    height: parent.height
-
-    Text {
-        id: description
-        anchors.horizontalCenter: parent.horizontalCenter
-        anchors.top: parent.top
-        anchors.topMargin: 30
-        wrapMode: Text.WordWrap
-
-        text: "Set the numeric password of your user. The lockscreen will" +
-              " ask for this PIN. This is <i>not</i> the PIN of your SIM" +
-              " card. Make sure to remember it."
-
-        width: 500
-    }
-
-    TextField {
-        id: userPin
-        anchors.top: description.bottom
-        placeholderText: qsTr("PIN")
-        echoMode: TextInput.Password
-        onTextChanged: validatePin(userPin, userPinRepeat, errorText)
-        text: config.userPassword
-
-        /* Let the virtual keyboard change to digits only */
-        inputMethodHints: Qt.ImhDigitsOnly
-        onActiveFocusChanged: {
-            if(activeFocus) {
-                Qt.inputMethod.update(Qt.ImQueryInput)
-            }
-        }
-
-        anchors.horizontalCenter: parent.horizontalCenter
-        anchors.topMargin: 50
-        width: 500
-    }
-
-    TextField {
-        id: userPinRepeat
-        anchors.top: userPin.bottom
-        placeholderText: qsTr("PIN (repeat)")
-        inputMethodHints: Qt.ImhDigitsOnly
-        echoMode: TextInput.Password
-        onTextChanged: validatePin(userPin, userPinRepeat, errorText)
-        text: config.userPassword
-
-        anchors.horizontalCenter: parent.horizontalCenter
-        anchors.topMargin: 50
-        width: 500
-    }
-
-    Text {
-        anchors.top: userPinRepeat.bottom
-        id: errorText
-        visible: false
-        wrapMode: Text.WordWrap
-
-        anchors.horizontalCenter: parent.horizontalCenter
-        anchors.topMargin: 50
-        width: 500
-    }
-
-    Button {
-        anchors.horizontalCenter: parent.horizontalCenter
-        anchors.top: errorText.bottom
-        anchors.topMargin: 40
-        width: 500
-
-        text: qsTr("Continue")
-        onClicked: {
-            if (validatePin(userPin, userPinRepeat, errorText)) {
-                config.userPassword = userPin.text;
-                navNext();
-            }
-        }
-    }
-}
diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/mobile.qml b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/mobile.qml
index 3821345d0400..69770610ad13 100644
--- a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/mobile.qml
+++ b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/mobile.qml
@@ -19,7 +19,7 @@ Page
         "welcome": null, /* titlebar disabled */
         "install_target": "Installation target",
         "install_target_confirm": "Warning",
-        "default_pin": "Lockscreen PIN",
+        "user_pass": "User password",
         "ssh_confirm": "SSH server",
         "ssh_credentials": "SSH credentials",
         "fs_selection": "Root filesystem",
@@ -33,8 +33,8 @@ Page
          "screens": ["welcome"]},
         {"name": "installTarget",
          "screens": ["install_target", "install_target_confirm"]},
-        {"name": "userPin",
-         "screens": ["default_pin"]},
+        {"name": "userPassword",
+         "screens": ["user_pass"]},
         {"name": "sshd",
          "screens": ["ssh_confirm", "ssh_credentials"]},
         {"name": "fsType",
@@ -46,7 +46,7 @@ Page
     ]
     property var featureIdByScreen: (function() {
         /* Put "features" above into an index of screen name -> feature id:
-         * featureIdByScreen = {"welcome": 0, "default_pin": 1, ...} */
+         * featureIdByScreen = {"welcome": 0, "user_pass": 1, ...} */
         var ret = {};
         for (var i=0; i<features.length; i++) {
             for (var j=0; j<features[i]["screens"].length; j++) {
@@ -253,7 +253,7 @@ Page
         return true;
     }
 
-    /* Input validation: user-screens (default_pin, ssh_credentials) */
+    /* Input validation: user-screens (user_pass, ssh_credentials) */
     function validatePin(userPin, userPinRepeat, errorText) {
         var pin = userPin.text;
         var repeat = userPinRepeat.text;
diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/mobile.qrc b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/mobile.qrc
index a35eed6b6a4e..27e592ad7401 100644
--- a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/mobile.qrc
+++ b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/mobile.qrc
@@ -7,7 +7,7 @@
   <file>install_target.qml</file> <!-- install from external to internal? -->
   <file>install_target_confirm.qml</file> <!-- overwrite internal storage? -->
 
-  <file>default_pin.qml</file> <!-- default user: pin -->
+  <file>user_pass.qml</file> <!-- default user: password -->
   <file>ssh_confirm.qml</file> <!-- sshd: enable or not? -->
   <file>ssh_credentials.qml</file> <!-- sshd user: username, password -->
   <file>fs_selection.qml</file> <!-- filesystem selection -->
diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/user_pass.qml b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/user_pass.qml
new file mode 100644
index 000000000000..a6bfba04e266
--- /dev/null
+++ b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/user_pass.qml
@@ -0,0 +1,95 @@
+/* SPDX-FileCopyrightText: 2020 Oliver Smith <ollieparanoid@postmarketos.org>
+ * SPDX-License-Identifier: GPL-3.0-or-later */
+import io.calamares.core 1.0
+import io.calamares.ui 1.0
+
+import QtQuick 2.10
+import QtQuick.Controls 2.10
+import QtQuick.Layouts 1.3
+import org.kde.kirigami 2.7 as Kirigami
+import QtGraphicalEffects 1.0
+import QtQuick.Window 2.3
+import QtQuick.VirtualKeyboard 2.1
+
+Item {
+    anchors.left: parent.left
+    anchors.top: parent.top
+    anchors.right: parent.right
+    width: parent.width
+    height: parent.height
+
+    Text {
+        id: description
+        anchors.horizontalCenter: parent.horizontalCenter
+        anchors.top: parent.top
+        anchors.topMargin: 30
+        wrapMode: Text.WordWrap
+
+        text: "Set the numeric password of your user. The lockscreen will" +
+              " ask for this PIN. This is <i>not</i> the PIN of your SIM" +
+              " card. Make sure to remember it."
+
+        width: 500
+    }
+
+    TextField {
+        id: userPass
+        anchors.top: description.bottom
+        placeholderText: qsTr("PIN")
+        echoMode: TextInput.Password
+        onTextChanged: validatePin(userPass, userPassRepeat, errorText)
+        text: config.userPassword
+
+        /* Let the virtual keyboard change to digits only */
+        inputMethodHints: Qt.ImhDigitsOnly
+        onActiveFocusChanged: {
+            if(activeFocus) {
+                Qt.inputMethod.update(Qt.ImQueryInput)
+            }
+        }
+
+        anchors.horizontalCenter: parent.horizontalCenter
+        anchors.topMargin: 50
+        width: 500
+    }
+
+    TextField {
+        id: userPassRepeat
+        anchors.top: userPass.bottom
+        placeholderText: qsTr("PIN (repeat)")
+        inputMethodHints: Qt.ImhDigitsOnly
+        echoMode: TextInput.Password
+        onTextChanged: validatePin(userPass, userPassRepeat, errorText)
+        text: config.userPassword
+
+        anchors.horizontalCenter: parent.horizontalCenter
+        anchors.topMargin: 50
+        width: 500
+    }
+
+    Text {
+        anchors.top: userPassRepeat.bottom
+        id: errorText
+        visible: false
+        wrapMode: Text.WordWrap
+
+        anchors.horizontalCenter: parent.horizontalCenter
+        anchors.topMargin: 50
+        width: 500
+    }
+
+    Button {
+        anchors.horizontalCenter: parent.horizontalCenter
+        anchors.top: errorText.bottom
+        anchors.topMargin: 40
+        width: 500
+
+        text: qsTr("Continue")
+        onClicked: {
+            if (validatePin(userPass, userPassRepeat, errorText)) {
+                config.userPassword = userPass.text;
+                navNext();
+            }
+        }
+    }
+}
