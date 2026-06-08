From: "linsui" <36977733+linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ldap-manager: use go tool for templ
Date: Mon, 08 Jun 2026 14:57:16 +0000
Message-ID: <529562.patch.56aba862e425@nixpkgs.nixlore.dev>
In-Reply-To: <529562@nixpkgs.nixlore.dev>
References: <529562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529562/commits/56aba862e425775ab586d891aa3a710821b9a826
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ld/ldap-manager/package.nix | 7 +------
 1 file changed, 1 insertion(+), 6 deletions(-)

diff --git a/pkgs/by-name/ld/ldap-manager/package.nix b/pkgs/by-name/ld/ldap-manager/package.nix
index 8884ce731d8a..5c5180fcf07b 100644
--- a/pkgs/by-name/ld/ldap-manager/package.nix
+++ b/pkgs/by-name/ld/ldap-manager/package.nix
@@ -2,7 +2,6 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
-  templ,
   versionCheckHook,
   nix-update-script,
 }:
@@ -20,17 +19,13 @@ buildGoModule (finalAttrs: {
 
   vendorHash = "sha256-sE8XGlQg6FLDfgYdioa5i5Gv8LyQo16p0oIaiyMOzZ4=";
 
-  nativeBuildInputs = [
-    templ
-  ];
-
   excludedPackages = [
     "internal/e2e"
     "internal/integration"
   ];
 
   preBuild = ''
-    templ generate
+    go tool templ generate
   '';
 
   ldflags = [
