From: "Henri Menke" <henri@henrimenke.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] sydbox: use versionCheckHook
Date: Tue, 13 Oct 2026 17:18:58 +0000
Message-ID: <573693.patch.1371ed9be7c0@nixpkgs.nixlore.dev>
In-Reply-To: <573693@nixpkgs.nixlore.dev>
References: <573693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573693/commits/1371ed9be7c08ce0fa5ba1d9fe7cc999d7b15d7d
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sy/sydbox/package.nix | 12 ++++--------
 1 file changed, 4 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/sy/sydbox/package.nix b/pkgs/by-name/sy/sydbox/package.nix
index 80f23f7927eb..0e9258f6558d 100644
--- a/pkgs/by-name/sy/sydbox/package.nix
+++ b/pkgs/by-name/sy/sydbox/package.nix
@@ -7,7 +7,7 @@
   pkg-config,
   rustPlatform,
   scdoc,
-  testers,
+  versionCheckHook,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -66,14 +66,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     make $makeFlags install-{man,vim}
   '';
 
-  passthru = {
-    tests.version = testers.testVersion {
-      package = finalAttrs.finalPackage;
-      command = "syd -V";
-    };
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
 
-    updateScript = nix-update-script { };
-  };
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     description = "Seccomp-based application sandbox";
