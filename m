From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] linux-pam: add more passthru.tests
Date: Mon, 23 Nov 2026 16:30:01 +0000
Message-ID: <592181.patch.5e0bf71a81bd@nixpkgs.nixlore.dev>
In-Reply-To: <592181@nixpkgs.nixlore.dev>
References: <592181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592181/commits/5e0bf71a81bd514d56eee4e1f8fbe68a9d14ae28
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/linux-pam/package.nix | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/linux-pam/package.nix b/pkgs/by-name/li/linux-pam/package.nix
index b6bf9f72ca14..c684c6b0d3ad 100644
--- a/pkgs/by-name/li/linux-pam/package.nix
+++ b/pkgs/by-name/li/linux-pam/package.nix
@@ -13,7 +13,6 @@
   libxcrypt,
   bash,
   bashNonInteractive,
-  nixosTests,
   meson,
   pkg-config,
   systemdLibs,
@@ -24,7 +23,6 @@
   w3m-batch,
   findXMLCatalogs,
   docbook_xsl_ns,
-  nix-update-script,
   withLogind ? lib.meta.availableOn stdenv.hostPlatform systemdLibs,
   withAudit ?
     lib.meta.availableOn stdenv.hostPlatform audit
@@ -32,6 +30,10 @@
     && lib.meta.availableOn stdenv.buildPlatform linuxHeaders,
   debugMode ? false, # warning: slower execution due to debug makes VM tests fail!
   withSelinux ? false,
+  # passthru
+  nixosTests,
+  testers,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -140,12 +142,18 @@ stdenv.mkDerivation (finalAttrs: {
   passthru = {
     tests = {
       inherit (nixosTests)
+        login
+        login-nosuid
         pam-oath-login
         pam-u2f
         pam-lastlog
         shadow
         sssd-ldap
         ;
+      pkg-config = testers.hasPkgConfigModules {
+        package = finalAttrs.finalPackage;
+        versionCheck = true;
+      };
     };
     updateScript = nix-update-script { };
   };
