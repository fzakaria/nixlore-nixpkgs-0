From: "Petr Portnov" <mrjarviscraft+nix@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] statix: use finalAttrs
Date: Mon, 08 Dec 2025 18:21:14 +0000
Message-ID: <469055.patch.c7bc3f06eecc@nixpkgs.nixlore.dev>
In-Reply-To: <469055@nixpkgs.nixlore.dev>
References: <469055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469055/commits/c7bc3f06eecc1ed1034a437d11465b03ab9349fc
X-GitHub-Login: JarvisCraft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
