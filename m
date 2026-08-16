From: "RoGreat" <roguegreat@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.customtkinter: 5.2.2 -> 6.0.0
Date: Sun, 16 Aug 2026 03:12:06 +0000
Message-ID: <553193.patch.cfbaff57be68@nixpkgs.nixlore.dev>
In-Reply-To: <553193@nixpkgs.nixlore.dev>
References: <553193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553193/commits/cfbaff57be68979779d16cbcef990130d131ee19
X-GitHub-Login: RoGreat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../0002-Fix-Copying-Fonts.patch              | 13 +++++++++++++
 .../python-modules/customtkinter/default.nix  | 19 ++++++++++---------
 2 files changed, 23 insertions(+), 9 deletions(-)
 create mode 100644 pkgs/development/python-modules/customtkinter/0002-Fix-Copying-Fonts.patch

diff --git a/pkgs/development/python-modules/customtkinter/0002-Fix-Copying-Fonts.patch b/pkgs/development/python-modules/customtkinter/0002-Fix-Copying-Fonts.patch
new file mode 100644
index 000000000000..38130d92654b
--- /dev/null
+++ b/pkgs/development/python-modules/customtkinter/0002-Fix-Copying-Fonts.patch
@@ -0,0 +1,13 @@
+diff --git a/customtkinter/windows/widgets/font/font_manager.py b/customtkinter/windows/widgets/font/font_manager.py
+index b3ef369d..ce097585 100644
+--- a/customtkinter/windows/widgets/font/font_manager.py
++++ b/customtkinter/windows/widgets/font/font_manager.py
+@@ -55,7 +55,7 @@ def load_font(cls, font_path: str) -> bool:
+         # Linux
+         elif sys.platform.startswith("linux"):
+             try:
+-                shutil.copy(font_path, os.path.expanduser(cls.linux_font_path))
++                shutil.copyfile(font_path, os.path.join(os.path.expanduser(cls.linux_font_path), os.path.basename(font_path)))
+                 return True
+             except Exception as err:
+                 sys.stderr.write("FontManager error: " + str(err) + "\n")
diff --git a/pkgs/development/python-modules/customtkinter/default.nix b/pkgs/development/python-modules/customtkinter/default.nix
index f085103a48af..b81e21cd6b98 100644
--- a/pkgs/development/python-modules/customtkinter/default.nix
+++ b/pkgs/development/python-modules/customtkinter/default.nix
@@ -8,19 +8,17 @@
   packaging,
   typing-extensions,
 }:
-let
+
+buildPythonPackage (finalAttrs: {
   pname = "customtkinter";
-  version = "5.2.2";
-in
-buildPythonPackage {
-  inherit pname version;
+  version = "6.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "TomSchimansky";
     repo = "CustomTkinter";
-    tag = "v${version}";
-    hash = "sha256-1g2wdXbUv5xNnpflFLXvU39s16kmwvuegKWd91E3qm4=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-rRkqyyWxWmJqXS9dT/T5K99+AGY6xDjtrKLRG/Yo7tc=";
   };
 
   build-system = [
@@ -34,7 +32,10 @@ buildPythonPackage {
     typing-extensions
   ];
 
-  patches = [ ./0001-Add-Missing-Cfg-Packages.patch ];
+  patches = [
+    ./0001-Add-Missing-Cfg-Packages.patch
+    ./0002-Fix-Copying-Fonts.patch
+  ];
 
   pythonImportsCheck = [ "customtkinter" ];
 
@@ -55,4 +56,4 @@ buildPythonPackage {
     '';
     maintainers = with lib.maintainers; [ _4evy ];
   };
-}
+})
