From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/23] nemo-seahorse: 6.6.0 -> 6.8.1
Date: Sun, 15 Nov 2026 05:49:21 +0000
Message-ID: <588480.patch.b7487a78a134@nixpkgs.nixlore.dev>
In-Reply-To: <588480@nixpkgs.nixlore.dev>
References: <588480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588480/commits/b7487a78a134fa88b49bfe02acebe37098b9ba16
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/linuxmint/nemo-extensions/compare/6.6.0...6.8.1
---
 pkgs/by-name/ne/nemo-seahorse/package.nix | 66 +++++++++--------------
 1 file changed, 26 insertions(+), 40 deletions(-)

diff --git a/pkgs/by-name/ne/nemo-seahorse/package.nix b/pkgs/by-name/ne/nemo-seahorse/package.nix
index b342e1b1274b..b83ed9dc6150 100644
--- a/pkgs/by-name/ne/nemo-seahorse/package.nix
+++ b/pkgs/by-name/ne/nemo-seahorse/package.nix
@@ -3,28 +3,32 @@
   lib,
   fetchFromGitHub,
   meson,
-  pkg-config,
   ninja,
   glib,
   gtk3,
-  nemo,
-  dbus-glib,
-  libcryptui,
-  gcr_3,
-  libnotify,
+  python3,
+  wrapGAppsHook3,
   gnupg,
-  gpgme,
+  file-roller,
 }:
 
+let
+  pythonEnv = python3.withPackages (
+    pp: with pp; [
+      pygobject3
+      gpg
+    ]
+  );
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "nemo-seahorse";
-  version = "6.6.0";
+  version = "6.8.1";
 
   src = fetchFromGitHub {
     owner = "linuxmint";
     repo = "nemo-extensions";
     tag = finalAttrs.version;
-    hash = "sha256-tXeMkaCYnWzg+6ng8Tyg4Ms1aUeE3xiEkQ3tKEX6Vv8=";
+    hash = "sha256-IDhgOwO4gCC/Wfi++qac7XDFW1qFdHvhOIWXraGojWg=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/nemo-seahorse";
@@ -32,54 +36,36 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     glib
     meson
-    pkg-config
     ninja
+    wrapGAppsHook3
   ];
 
   buildInputs = [
     glib
     gtk3
-    nemo
-    gpgme
-    dbus-glib
-    libcryptui
-    gcr_3
-    libnotify
-    gnupg
+    pythonEnv
   ];
 
+  preFixup = ''
+    gappsWrapperArgs+=(
+      --prefix PATH : "${lib.makeBinPath [ file-roller ]}"
+    )
+  '';
+
   postInstall = ''
     glib-compile-schemas $out/share/glib-2.0/schemas
   '';
 
-  env.PKG_CONFIG_LIBNEMO_EXTENSION_EXTENSIONDIR = "${placeholder "out"}/${nemo.extensiondir}";
-
   meta = {
     homepage = "https://github.com/linuxmint/nemo-extensions/tree/master/nemo-seahorse";
     changelog = "https://github.com/linuxmint/nemo-extensions/blob/master/nemo-seahorse/ChangeLog";
-    description = "Nemo seahorse extension";
+    description = "Nemo seahorse action";
     longDescription = ''
-      You can add the extension to nemo using the following configuration:
-      ```nix
-      {
-        environment.systemPackages = with pkgs; [
-          (nemo-with-extensions.override {
-            extensions = [ nemo-seahorse ];
-          })
-        ];
-
-        services.dbus.packages = with pkgs; [
-          libcryptui
-        ];
+      nemo-seahorse is a Nemo action which allows encryption and
+      decryption of OpenPGP files using GnuPG.
 
-        services.desktopManager.gnome.extraGSettingsOverridePackages = with pkgs; [
-          nemo
-          gcr_3
-          libcryptui
-          nemo-seahorse
-        ];
-      }
-      ```
+      To use this, add nemo-seahorse directly to environment.systemPackages
+      instead of overriding nemo-with-extensions.
     '';
     license = lib.licenses.gpl2Plus;
     platforms = lib.platforms.linux;
