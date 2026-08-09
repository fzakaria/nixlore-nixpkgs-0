From: "mksafavi" <mksafavi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tractor: 5.1.0 -> 5.2.0
Date: Sun, 09 Aug 2026 13:18:05 +0000
Message-ID: <550784.patch.5695c7a0f4ac@nixpkgs.nixlore.dev>
In-Reply-To: <550784@nixpkgs.nixlore.dev>
References: <550784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550784/commits/5695c7a0f4ac63b1f1810f176366419b1632db52
X-GitHub-Login: mksafavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix the comment about the version updates
---
 pkgs/by-name/ca/carburetor/package.nix             |  2 +-
 pkgs/by-name/tr/tractor/fix-gsettings-schema.patch | 13 -------------
 pkgs/by-name/tr/tractor/package.nix                |  8 +++-----
 3 files changed, 4 insertions(+), 19 deletions(-)
 delete mode 100644 pkgs/by-name/tr/tractor/fix-gsettings-schema.patch

diff --git a/pkgs/by-name/ca/carburetor/package.nix b/pkgs/by-name/ca/carburetor/package.nix
index c7d96c44cede..1763804bea41 100644
--- a/pkgs/by-name/ca/carburetor/package.nix
+++ b/pkgs/by-name/ca/carburetor/package.nix
@@ -13,7 +13,7 @@
   tractor,
 }:
 let
-  # This package should be updated together with pkgs/by-name/tr/tractor/package.nix
+  # This package and pkgs/by-name/tr/tractor/package.nix should be updated to their latest available versions together.
   version = "5.1.1";
 in
 python3Packages.buildPythonApplication {
diff --git a/pkgs/by-name/tr/tractor/fix-gsettings-schema.patch b/pkgs/by-name/tr/tractor/fix-gsettings-schema.patch
deleted file mode 100644
index a6e5d056b812..000000000000
--- a/pkgs/by-name/tr/tractor/fix-gsettings-schema.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/src/tractor/db.py b/src/tractor/db.py
-index 6f39bc4..22fbdd2 100644
---- a/src/tractor/db.py
-+++ b/src/tractor/db.py
-@@ -15,7 +15,7 @@ def dconf() -> Gio.Settings:
-     """
-     schema = "org.tractor"
-     schemas = Gio.SettingsSchemaSource.get_default()
--    if not Gio.SettingsSchemaSource.lookup(schemas, schema, False):
-+    if not Gio.SettingsSchemaSource.lookup(schemas, schema, recursive=True):
-         gschema_dir = "/usr/share/glib-2.0/schemas/"
-         for directory in GLib.get_system_data_dirs():
-             gdir = f"{directory}/glib-2.0/schemas/"
diff --git a/pkgs/by-name/tr/tractor/package.nix b/pkgs/by-name/tr/tractor/package.nix
index c05e8da59838..b3513b1a2d76 100644
--- a/pkgs/by-name/tr/tractor/package.nix
+++ b/pkgs/by-name/tr/tractor/package.nix
@@ -16,8 +16,8 @@
 }:
 
 let
-  # This package should be updated together with pkgs/by-name/ca/carburetor/package.nix
-  version = "5.1.0";
+  # This package and pkgs/by-name/ca/carburetor/package.nix should be updated to their latest available versions together.
+  version = "5.2.0";
 in
 python3Packages.buildPythonApplication {
   pname = "tractor";
@@ -30,11 +30,9 @@ python3Packages.buildPythonApplication {
     owner = "tractor";
     repo = "tractor";
     tag = version;
-    hash = "sha256-pyGDxHOpaZutUhXRwGAN77fGNn68EWIGgWu80avkuSI=";
+    hash = "sha256-aO8lRtOE+nrgfwLZhNEriSL/2FZ6UtFCazVBU7evx64=";
   };
 
-  patches = [ ./fix-gsettings-schema.patch ];
-
   nativeBuildInputs = [
     glib
     gobject-introspection
