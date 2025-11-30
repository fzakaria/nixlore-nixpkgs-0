From: "Adriano Caloiaroooo" <adriano.caloiaro@greenhouse.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qutebrowser: fix MacOS app bundle to register qutebrowser as browser
Date: Sun, 30 Nov 2025 04:55:08 +0000
Message-ID: <466480.patch.223d49b584ee@nixpkgs.nixlore.dev>
In-Reply-To: <466480@nixpkgs.nixlore.dev>
References: <466480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466480/commits/223d49b584ee0897e1728624d51ccc4a2781cfdb
X-GitHub-Login: acaloiaro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package currently uses `desktopToDarwinBundle` to generate an app
bundle (qutebrowser.app) from the qutebrowser XDG Desktop specification
file (./misc/org.qutebrowser.qutebrowser.desktop).

Since `desktopToDarwinBundle` doesn't use the MIME metadata from the
.desktop file, it does not generate necessary keys in Info.plist for
qutebrowser to be recognized by MacOS  as a valid browser.

This change updates the bundle's Info.plist to correctly register
qutebrowser as a browser on MacOS
---
 pkgs/by-name/qu/qutebrowser/package.nix       | 14 ++++++--
 .../qu/qutebrowser/patch-bundle-info.py       | 34 +++++++++++++++++++
 2 files changed, 46 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/qu/qutebrowser/patch-bundle-info.py

diff --git a/pkgs/by-name/qu/qutebrowser/package.nix b/pkgs/by-name/qu/qutebrowser/package.nix
index 5dbda57817f2..fd45e2bbec25 100644
--- a/pkgs/by-name/qu/qutebrowser/package.nix
+++ b/pkgs/by-name/qu/qutebrowser/package.nix
@@ -22,7 +22,6 @@
   enableVulkan ? false,
   vulkan-loader,
 }:
-
 let
   isQt6 = lib.versions.major qt6Packages.qtbase.version == "6";
   pdfjs =
@@ -37,7 +36,6 @@ let
 
   version = "3.6.2";
 in
-
 python3.pkgs.buildPythonApplication {
   pname = "qutebrowser" + lib.optionalString (!isQt6) "-qt5";
   inherit version;
@@ -160,6 +158,18 @@ python3.pkgs.buildPythonApplication {
       )
     '';
 
+  # `fixupPhase` uses `desktopToDarwinBundle` to generate an app bundle
+  # (qutebrowser.app) from the qutebrowser XDG Desktop specification
+  # file (./misc/org.qutebrowser.qutebrowser.desktop). Because
+  # `desktopToDarwinBundle` doesn't use the MIME metadata from the .desktop
+  # file, it does not generate necessary keys in Info.plist for qutebrowser to
+  # be recognized by MacOS  as a valid browser.
+  #
+  # This phase adds those keys.
+  postFixup = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    python3 ${./patch-bundle-info.py} "$out/Applications/qutebrowser.app/Contents/Info.plist"
+  '';
+
   meta = {
     homepage = "https://github.com/qutebrowser/qutebrowser";
     changelog = "https://github.com/qutebrowser/qutebrowser/blob/v${version}/doc/changelog.asciidoc";
diff --git a/pkgs/by-name/qu/qutebrowser/patch-bundle-info.py b/pkgs/by-name/qu/qutebrowser/patch-bundle-info.py
new file mode 100644
index 000000000000..d3f051568c84
--- /dev/null
+++ b/pkgs/by-name/qu/qutebrowser/patch-bundle-info.py
@@ -0,0 +1,34 @@
+import plistlib
+import sys
+
+plist_path = sys.argv[1]
+
+# Load existing Info.plist
+with open(plist_path, 'rb') as f:
+    pl = plistlib.load(f)
+
+# These document types are required to be considered a browser by System Preferences
+document_types = [
+    {
+        'CFBundleTypeName': 'HTML Document',
+        'CFBundleTypeRole': 'Viewer',
+        'LSItemContentTypes': ['public.html', 'public.xhtml']
+    }
+]
+# These URL schemes are required to be considered a browser by System Preferences
+url_types = [
+    {
+        'CFBundleURLName': 'http(s) URLs',
+        'CFBundleURLSchemes': ['http', 'https']
+    },
+    {
+        'CFBundleURLName': 'local file URLs',
+        'CFBundleURLSchemes': ['file']
+    }
+]
+
+pl['CFBundleDocumentTypes'] = document_types
+pl['CFBundleURLTypes'] = url_types
+
+with open(plist_path, 'wb') as f:
+    plistlib.dump(pl, f)
