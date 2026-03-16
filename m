From: "Marc Jakobi" <marc@jakobi.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] atuin: add nushell-integration test
Date: Mon, 16 Mar 2026 15:35:42 +0000
Message-ID: <500432.patch.fa6a15818099@nixpkgs.nixlore.dev>
In-Reply-To: <500432@nixpkgs.nixlore.dev>
References: <500432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500432/commits/fa6a15818099a425da7aef39b762bbf01ee80cf3
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/at/atuin/package.nix | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/pkgs/by-name/at/atuin/package.nix b/pkgs/by-name/at/atuin/package.nix
index 588b55191b10..63d330e8e62a 100644
--- a/pkgs/by-name/at/atuin/package.nix
+++ b/pkgs/by-name/at/atuin/package.nix
@@ -4,8 +4,11 @@
   fetchFromGitHub,
   installShellFiles,
   rustPlatform,
+  runCommandLocal,
   nixosTests,
   nix-update-script,
+  nushell,
+  atuin,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -59,6 +62,21 @@ rustPlatform.buildRustPackage (finalAttrs: {
   passthru = {
     tests = {
       inherit (nixosTests) atuin atuin-programs;
+      nushell-integration =
+        runCommandLocal "test-${atuin.name}-nushell-integration"
+          {
+            nativeBuildInputs = [
+              nushell
+              atuin
+            ];
+            meta.platforms = nushell.meta.platforms;
+          }
+          ''
+            export HOME="$NIX_BUILD_ROOT"
+            mkdir $out
+            nu -c "atuin init nu | save atuin.nu"
+            nu -c "source atuin.nu"
+          '';
     };
     updateScript = nix-update-script { };
   };
