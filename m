From: "Petr Portnov" <mrjarviscraft+nix@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] statix: use finalAttrs
Date: Tue, 09 Dec 2025 01:59:26 +0000
Message-ID: <469146.patch.833a2741d0de@nixpkgs.nixlore.dev>
In-Reply-To: <469146@nixpkgs.nixlore.dev>
References: <469146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469146/commits/833a2741d0de7d09a17230c2b1313e1ab084ad4f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c7bc3f06eecc1ed1034a437d11465b03ab9349fc)
---
 pkgs/by-name/st/statix/package.nix | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/st/statix/package.nix b/pkgs/by-name/st/statix/package.nix
index e3feff3d0bc7..1a68543c2586 100644
--- a/pkgs/by-name/st/statix/package.nix
+++ b/pkgs/by-name/st/statix/package.nix
@@ -4,9 +4,10 @@
   fetchFromGitHub,
   withJson ? true,
   stdenv,
+  versionCheckHook,
 }:
 
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "statix";
   # also update version of the vim plugin in
   # pkgs/applications/editors/vim/plugins/overrides.nix
@@ -16,7 +17,7 @@ rustPlatform.buildRustPackage rec {
   src = fetchFromGitHub {
     owner = "oppiliappan";
     repo = "statix";
-    rev = "v${version}";
+    tag = "v${finalAttrs.version}";
     sha256 = "sha256-bMs3XMiGP6sXCqdjna4xoV6CANOIWuISSzCaL5LYY4c=";
   };
 
@@ -27,14 +28,18 @@ rustPlatform.buildRustPackage rec {
   # tests are failing on darwin
   doCheck = !stdenv.hostPlatform.isDarwin;
 
-  meta = with lib; {
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--version";
+
+  meta = {
     description = "Lints and suggestions for the nix programming language";
     homepage = "https://github.com/oppiliappan/statix";
-    license = licenses.mit;
+    license = lib.licenses.mit;
     mainProgram = "statix";
-    maintainers = with maintainers; [
+    maintainers = with lib.maintainers; [
       nerdypepper
       progrm_jarvis
     ];
   };
-}
+})
