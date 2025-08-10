From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 058/100] linux-pam: fix platform checks for audit/logind
Date: Sun, 10 Aug 2025 10:36:25 +0000
Message-ID: <432489.patch.b32f4f8996fc@nixpkgs.nixlore.dev>
In-Reply-To: <432489@nixpkgs.nixlore.dev>
References: <432489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432489/commits/b32f4f8996fce8f205e76b1b0ec7a8784b121778
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/linux-pam/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/linux-pam/package.nix b/pkgs/by-name/li/linux-pam/package.nix
index 3d41329f2701..ab8dbd8dacbc 100644
--- a/pkgs/by-name/li/linux-pam/package.nix
+++ b/pkgs/by-name/li/linux-pam/package.nix
@@ -20,6 +20,8 @@
   findXMLCatalogs,
   docbook_xsl_ns,
   nix-update-script,
+  withLogind ? lib.meta.availableOn stdenv.hostPlatform systemdLibs,
+  withAudit ? lib.meta.availableOn stdenv.hostPlatform audit,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -66,8 +68,10 @@ stdenv.mkDerivation (finalAttrs: {
     db4
     libxcrypt
   ]
-  ++ lib.optionals stdenv.buildPlatform.isLinux [
+  ++ lib.optionals withAudit [
     audit
+  ]
+  ++ lib.optionals withLogind [
     systemdLibs
   ];
 
@@ -75,8 +79,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   mesonAutoFeatures = "auto";
   mesonFlags = [
-    (lib.mesonEnable "logind" stdenv.buildPlatform.isLinux)
-    (lib.mesonEnable "audit" stdenv.buildPlatform.isLinux)
+    (lib.mesonEnable "logind" withLogind)
+    (lib.mesonEnable "audit" withAudit)
     (lib.mesonEnable "pam_lastlog" (!stdenv.hostPlatform.isMusl)) # TODO: switch to pam_lastlog2, pam_lastlog is deprecated and broken on musl
     (lib.mesonEnable "pam_unix" true)
     # (lib.mesonBool "pam-debug" true) # warning: slower execution due to debug makes VM tests fail!
