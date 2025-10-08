From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] calamares-nixos-extensions: avoid filenames with an @ in them
Date: Wed, 08 Oct 2025 23:54:41 +0000
Message-ID: <450122.patch.232410970a26@nixpkgs.nixlore.dev>
In-Reply-To: <450122@nixpkgs.nixlore.dev>
References: <450122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450122/commits/232410970a2646e04570b508398993bd61cba2df
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's the error that results:

```
$ nix-instantiate --json --eval --expr "with import ./. {}; lib.filesystem.listFilesRecursive ./."
error:
       … while evaluating list element at index 9580

       error: path '4bfkfxg5by86kjh29kbmlzlcgs8kwyjg-notesqml@unfree.qml' is not a valid store path: name 'notesqml@unfree.qml' contains illegal character '@'
```
---
 .../ca/calamares-nixos-extensions/package.nix |  4 +++
 .../src/branding/nixos/notesqml-unfree.qml    | 34 +++++++++++++++++++
 .../src/branding/nixos/notesqml@unfree.qml    | 34 -------------------
 3 files changed, 38 insertions(+), 34 deletions(-)
 create mode 100644 pkgs/by-name/ca/calamares-nixos-extensions/src/branding/nixos/notesqml-unfree.qml
 delete mode 100644 pkgs/by-name/ca/calamares-nixos-extensions/src/branding/nixos/notesqml@unfree.qml

diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/package.nix b/pkgs/by-name/ca/calamares-nixos-extensions/package.nix
index 5dcf4ace066e..b8aa29140871 100644
--- a/pkgs/by-name/ca/calamares-nixos-extensions/package.nix
+++ b/pkgs/by-name/ca/calamares-nixos-extensions/package.nix
@@ -12,11 +12,15 @@ stdenv.mkDerivation (finalAttrs: {
 
   installPhase = ''
     runHook preInstall
+
     mkdir -p $out/{etc,lib,share}/calamares
     cp -r modules $out/lib/calamares/
     cp -r config/* $out/etc/calamares/
     cp -r branding $out/share/calamares/
 
+    # Nixpkgs doesn't like having files with `@` symbols in them.
+    mv $out/share/calamares/branding/nixos/notesqml{-,@}unfree.qml
+
     substituteInPlace $out/etc/calamares/settings.conf --replace-fail @out@ $out
     substituteInPlace $out/etc/calamares/modules/locale.conf --replace-fail @glibcLocales@ ${glibcLocales}
 
diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/branding/nixos/notesqml-unfree.qml b/pkgs/by-name/ca/calamares-nixos-extensions/src/branding/nixos/notesqml-unfree.qml
new file mode 100644
index 000000000000..4407d167c3bc
--- /dev/null
+++ b/pkgs/by-name/ca/calamares-nixos-extensions/src/branding/nixos/notesqml-unfree.qml
@@ -0,0 +1,34 @@
+import io.calamares.core
+
+import QtQuick
+import QtQuick.Controls
+import QtQuick.Layouts
+import org.kde.kirigami as Kirigami
+
+Page {
+    width: parent.width
+    height: parent.height
+
+    ColumnLayout {
+        width: parent.width
+        spacing: Kirigami.Units.smallSpacing
+
+        Column {
+            Layout.fillWidth: true
+
+            Text {
+                text: qsTr("NixOS is fully open source, but it also provides optional software packages that do not respect users' freedom to run, copy, distribute, study, change and improve the software, and are commonly not open source. By default such \"unfree\" packages are not allowed, but you can enable it here. If you check this box, you agree that unfree software may be installed which might have additional End User License Agreements (EULAs) that you need to agree to. If not enabled, some hardware (notably Nvidia GPUs and some WiFi chips) might not work or not work optimally.<br/>")
+                width: parent.width
+                wrapMode: Text.WordWrap
+            }
+
+            CheckBox {
+                text: qsTr("Allow unfree software")
+
+                onCheckedChanged: {
+                    Global.insert("nixos_allow_unfree", checked)
+                }
+            }
+        }
+    }
+}
diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/branding/nixos/notesqml@unfree.qml b/pkgs/by-name/ca/calamares-nixos-extensions/src/branding/nixos/notesqml@unfree.qml
deleted file mode 100644
index 4407d167c3bc..000000000000
--- a/pkgs/by-name/ca/calamares-nixos-extensions/src/branding/nixos/notesqml@unfree.qml
+++ /dev/null
@@ -1,34 +0,0 @@
-import io.calamares.core
-
-import QtQuick
-import QtQuick.Controls
-import QtQuick.Layouts
-import org.kde.kirigami as Kirigami
-
-Page {
-    width: parent.width
-    height: parent.height
-
-    ColumnLayout {
-        width: parent.width
-        spacing: Kirigami.Units.smallSpacing
-
-        Column {
-            Layout.fillWidth: true
-
-            Text {
-                text: qsTr("NixOS is fully open source, but it also provides optional software packages that do not respect users' freedom to run, copy, distribute, study, change and improve the software, and are commonly not open source. By default such \"unfree\" packages are not allowed, but you can enable it here. If you check this box, you agree that unfree software may be installed which might have additional End User License Agreements (EULAs) that you need to agree to. If not enabled, some hardware (notably Nvidia GPUs and some WiFi chips) might not work or not work optimally.<br/>")
-                width: parent.width
-                wrapMode: Text.WordWrap
-            }
-
-            CheckBox {
-                text: qsTr("Allow unfree software")
-
-                onCheckedChanged: {
-                    Global.insert("nixos_allow_unfree", checked)
-                }
-            }
-        }
-    }
-}
