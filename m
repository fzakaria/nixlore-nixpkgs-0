From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tlsx: 1.4.0 -> 1.4.5
Date: Sat, 14 Nov 2026 11:50:10 +0000
Message-ID: <588099.patch.1675cb302302@nixpkgs.nixlore.dev>
In-Reply-To: <588099@nixpkgs.nixlore.dev>
References: <588099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588099/commits/1675cb3023024ee54b9eb263e5866602612bf4e5
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/projectdiscovery/tlsx/releases/tag/v1.4.5
---
 pkgs/by-name/tl/tlsx/package.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/tl/tlsx/package.nix b/pkgs/by-name/tl/tlsx/package.nix
index 6019d5bba5d5..3e4446a3c4df 100644
--- a/pkgs/by-name/tl/tlsx/package.nix
+++ b/pkgs/by-name/tl/tlsx/package.nix
@@ -9,7 +9,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "tlsx";
-  version = "1.4.0";
+  version = "1.4.5";
 
   __structuredAttrs = true;
 
@@ -17,10 +17,10 @@ buildGoModule (finalAttrs: {
     owner = "projectdiscovery";
     repo = "tlsx";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-mr9eMFgbc8RmuADnBERxiGQ3CIq5vt3JOZ2Di1cwtW8=";
+    hash = "sha256-clKmXZxfP5xZZUNFZ+N/Y+cQnhe1wJC+QIlkrJ+L5KY=";
   };
 
-  vendorHash = "sha256-stTcRPCddn2S65F/QPBZdvoe56hPji1FxrIAMGW34z0=";
+  vendorHash = "sha256-kzzQx5+A/TZ8wBex01nuhJx9gkE2Ef9EOkkqlBEBNzc=";
 
   nativeInstallCheckInputs = [
     versionCheckHook
@@ -32,7 +32,10 @@ buildGoModule (finalAttrs: {
   # Tests require network access
   doCheck = false;
 
-  doInstallCheck = true;
+  # Version is out-dated upstream
+  doInstallCheck = false;
+
+  versionCheckProgramArg = [ "-version" ];
 
   versionCheckKeepEnvironment = [ "HOME" ];
 
@@ -48,5 +51,6 @@ buildGoModule (finalAttrs: {
     changelog = "https://github.com/projectdiscovery/tlsx/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "tlsx";
   };
 })
