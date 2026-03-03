From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] freeipa: modernize derivation
Date: Tue, 03 Mar 2026 16:15:05 +0000
Message-ID: <496259.patch.eabd21e43414@nixpkgs.nixlore.dev>
In-Reply-To: <496259@nixpkgs.nixlore.dev>
References: <496259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496259/commits/eabd21e434140ec58bdca220ffede64e1019ce76
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/freeipa/package.nix | 15 +++++++--------
 1 file changed, 7 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/fr/freeipa/package.nix b/pkgs/by-name/fr/freeipa/package.nix
index fa66da6d8212..6813e656de96 100644
--- a/pkgs/by-name/fr/freeipa/package.nix
+++ b/pkgs/by-name/fr/freeipa/package.nix
@@ -27,7 +27,7 @@
   libverto,
   libpwquality,
   systemd,
-  python3,
+  python3Packages,
   bind,
   sssd,
   jre,
@@ -39,7 +39,7 @@
 }:
 
 let
-  pythonInputs = with python3.pkgs; [
+  pythonInputs = with python3Packages; [
     distutils
     six
     python-ldap
@@ -73,12 +73,12 @@ let
     enableLDAP = true;
   };
 in
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "freeipa";
   version = "4.12.5";
 
   src = fetchurl {
-    url = "https://releases.pagure.org/freeipa/freeipa-${version}.tar.gz";
+    url = "https://releases.pagure.org/freeipa/freeipa-${finalAttrs.version}.tar.gz";
     hash = "sha256-jvXS9Hx9VGFccFL19HogfH15JVIW7pc3/TY1pOvJglM=";
   };
 
@@ -96,7 +96,7 @@ stdenv.mkDerivation rec {
   ];
 
   nativeBuildInputs = [
-    python3.pkgs.wrapPython
+    python3Packages.wrapPython
     jre
     rhino
     lesscpy
@@ -115,7 +115,6 @@ stdenv.mkDerivation rec {
     xmlrpc_c
     ding-libs
     p11-kit
-    python3
     nspr
     nss
     _389-ds-base
@@ -178,7 +177,7 @@ stdenv.mkDerivation rec {
   nativeInstallCheckInputs = [
     versionCheckHook
   ];
-  versionCheckProgram = "${placeholder "out"}/bin/${meta.mainProgram}";
+  versionCheckProgram = "${placeholder "out"}/bin/ipa";
   doInstallCheck = true;
 
   meta = {
@@ -199,4 +198,4 @@ stdenv.mkDerivation rec {
     platforms = lib.platforms.linux;
     mainProgram = "ipa";
   };
-}
+})
