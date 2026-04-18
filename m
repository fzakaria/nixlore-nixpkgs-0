From: "Shaun Ren" <shaun@sren.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tinyauth: 5.0.6 -> 5.0.7
Date: Sat, 18 Apr 2026 22:24:47 +0000
Message-ID: <511251.patch.4d31c3a58d30@nixpkgs.nixlore.dev>
In-Reply-To: <511251@nixpkgs.nixlore.dev>
References: <511251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511251/commits/4d31c3a58d303a91c5285ae1c9ae95d2869e2ed9
X-GitHub-Login: shaunren
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/tinyauth/package.nix | 14 ++++----------
 1 file changed, 4 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/ti/tinyauth/package.nix b/pkgs/by-name/ti/tinyauth/package.nix
index 25da0d6f6354..b70cf0f74a1c 100644
--- a/pkgs/by-name/ti/tinyauth/package.nix
+++ b/pkgs/by-name/ti/tinyauth/package.nix
@@ -2,7 +2,6 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
-  git,
   stdenvNoCC,
   bun,
   nixosTests,
@@ -11,17 +10,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "tinyauth";
-  version = "5.0.6";
+  version = "5.0.7";
 
   src = fetchFromGitHub {
     owner = "steveiliop56";
     repo = "tinyauth";
     tag = "v${finalAttrs.version}";
-    fetchSubmodules = true;
-    hash = "sha256-V75kjO34b1DBBI5aJMfn9finHSbVbWqQ34CH68gzrig=";
+    hash = "sha256-VeII5jSNUJpGZgqons1o1fp6KXxDOBhSMciSqtQfaC4=";
   };
 
-  vendorHash = "sha256-iyduJgKt9OAkOY6J8J1GztCkYEssr/TcB43L6/Qdzmc=";
+  vendorHash = "sha256-XP+kVfcDKWAvBdrvGjiTdWh7jNe6qiDsgVjPrFFPoDU=";
 
   subPackages = [ "cmd/tinyauth" ];
 
@@ -37,10 +35,6 @@ buildGoModule (finalAttrs: {
     cp -r ${finalAttrs.frontend}/dist internal/assets/dist
   '';
 
-  postPatch = ''
-    ${lib.getExe git} apply --directory paerser/ patches/nested_maps.diff
-  '';
-
   frontend = stdenvNoCC.mkDerivation {
     pname = "tinyauth-frontend";
     inherit (finalAttrs) version src;
@@ -83,7 +77,7 @@ buildGoModule (finalAttrs: {
     '';
 
     outputHashMode = "recursive";
-    outputHash = "sha256-pd5v5lD8Lyhf21OQvzjDTh63EcAe7E1OAoQuFGhAOX8=";
+    outputHash = "sha256-FRACDa1akm+JnYIRwNXRcomzDIMCIAlJDbjMyS77sNA=";
   };
 
   passthru = {
