From: "Oliver Smith" <ollieparanoid@postmarketos.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 022/100] [mobile] Refactor screen navigation logic
Date: Sun, 03 Aug 2025 13:21:44 +0000
Message-ID: <430636.patch.4cbf5c9f62bc@nixpkgs.nixlore.dev>
In-Reply-To: <430636@nixpkgs.nixlore.dev>
References: <430636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430636/commits/4cbf5c9f62bc8a099dfc92db0a59ec89e63737a0
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Organize the screens into features and replace all navTo() calls with
hardcoded screen names with new navNext() and navNextFeature()
functions.
---
 .../src/modules/mobile/default_pin.qml        |  2 +-
 .../src/modules/mobile/fde_confirm.qml        |  4 +-
 .../src/modules/mobile/fde_pass.qml           |  2 +-
 .../src/modules/mobile/mobile.qml             | 47 +++++++++++++++++++
 .../src/modules/mobile/ssh_confirm.qml        |  4 +-
 .../src/modules/mobile/ssh_credentials.qml    |  2 +-
 .../src/modules/mobile/welcome.qml            |  2 +-
 7 files changed, 55 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/default_pin.qml b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/default_pin.qml
index 7c4b4ce5c0e7..f8e8487c4498 100644
--- a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/default_pin.qml
+++ b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/default_pin.qml
@@ -88,7 +88,7 @@ Item {
         onClicked: {
             if (validatePin(userPin, userPinRepeat, errorText)) {
                 config.userPassword = userPin.text;
-                navTo("ssh_confirm");
+                navNext();
             }
         }
     }
diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/fde_confirm.qml b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/fde_confirm.qml
index 45d6e8453e94..a7efc82d91ca 100644
--- a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/fde_confirm.qml
+++ b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/fde_confirm.qml
@@ -46,7 +46,7 @@ Item {
         text: qsTr("Enable")
         onClicked: {
             config.isFdeEnabled = true;
-            navTo("fde_pass");
+            navNext();
         }
     }
 
@@ -59,7 +59,7 @@ Item {
         text: qsTr("Disable")
         onClicked: {
             config.isFdeEnabled = false;
-            navTo("install_confirm");
+            navNextFeature();
         }
     }
 }
diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/fde_pass.qml b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/fde_pass.qml
index 43be4e3cdadf..46e468ed3a67 100644
--- a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/fde_pass.qml
+++ b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/fde_pass.qml
@@ -73,7 +73,7 @@ Item {
         onClicked: {
             if (validatePassword(password, passwordRepeat, errorText)) {
                 config.fdePassword = password.text;
-                navTo("install_confirm");
+                navNext();
             }
         }
     }
diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/mobile.qml b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/mobile.qml
index e2bc065bbac2..1d5c63bb251b 100644
--- a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/mobile.qml
+++ b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/mobile.qml
@@ -25,6 +25,29 @@ Page
         "install_confirm": "Ready to install",
         "wait": null
     }
+    property var features: [
+        {"name": "welcome",
+         "screens": ["welcome"]},
+        {"name": "userPin",
+         "screens": ["default_pin"]},
+        {"name": "sshd",
+         "screens": ["ssh_confirm", "ssh_credentials"]},
+        {"name": "fde",
+         "screens": ["fde_confirm", "fde_pass"]},
+        {"name": "installConfirm",
+         "screens": ["install_confirm", "wait"]}
+    ]
+    property var featureIdByScreen: (function() {
+        /* Put "features" above into an index of screen name -> feature id:
+         * featureIdByScreen = {"welcome": 0, "default_pin": 1, ...} */
+        var ret = {};
+        for (var i=0; i<features.length; i++) {
+            for (var j=0; j<features[i]["screens"].length; j++) {
+                ret[ features[i]["screens"][j] ] = i;
+            }
+        }
+        return ret;
+    }())
     /* Only allow characters, that can be typed in with the initramfs on-screen keyboard
      * (osk-sdl: see src/keyboard.cpp). FIXME: make configurable, but keep this as default? */
      property var allowed_chars:
@@ -141,6 +164,30 @@ Page
         timer.triggered.connect(ViewManager.next);
         timer.start();
     }
+    function navNextFeature() {
+        var id = featureIdByScreen[screen] + 1;
+        console.log("Navigating to feature: " + features[id]["name"]);
+        return navTo(features[id]["screens"][0]);
+    }
+    function navNext() {
+        var featureId = featureIdByScreen[screen];
+        var featureScreens = features[featureId]["screens"];
+        for (var i = 0; i<featureScreens.length; i++) {
+            /* Seek ahead until i is current screen */
+            if (featureScreens[i] != screen)
+                continue;
+
+            /* Navigate to next screen in same feature */
+            if (i + 1 < featureScreens.length) {
+                var screenNext = featureScreens[i + 1];
+                return navTo(screenNext);
+            }
+
+            /* Screen is last in feature */
+            return navNextFeature();
+        }
+        console.log("ERROR: navNext() failed for screen: " + screen);
+    }
     function navBack() {
         if (screenPrevious.length)
             return navTo(screenPrevious.pop(), false);
diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/ssh_confirm.qml b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/ssh_confirm.qml
index 2e1fb29d233a..f35fbccfe239 100644
--- a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/ssh_confirm.qml
+++ b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/ssh_confirm.qml
@@ -49,7 +49,7 @@ Item {
         text: qsTr("Enable")
         onClicked: {
             config.isSshEnabled = true;
-            navTo("ssh_credentials");
+            navNext();
         }
     }
 
@@ -62,7 +62,7 @@ Item {
         text: qsTr("Disable")
         onClicked: {
             config.isSshEnabled = false;
-            navTo("fde_confirm");
+            navNextFeature();
         }
     }
 }
diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/ssh_credentials.qml b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/ssh_credentials.qml
index eeca21078ba1..927eca0a6636 100644
--- a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/ssh_credentials.qml
+++ b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/ssh_credentials.qml
@@ -100,7 +100,7 @@ Item {
                 config.sshdUsername = username.text;
                 config.sshdPassword = password.text;
 
-                navTo("fde_confirm");
+                navNext();
             }
         }
     }
diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/welcome.qml b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/welcome.qml
index 69525e23f6dc..6f0fbbe000e3 100644
--- a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/welcome.qml
+++ b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/welcome.qml
@@ -58,7 +58,7 @@ Page
                 width: 500
 
                 text: qsTr("Continue")
-                onClicked: navTo("default_pin")
+                onClicked: navNext()
             }
         }
     }
