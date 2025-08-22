From: "Bryan Lai" <bryanlais@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] hydra-check: add basic passthru.tests
Date: Fri, 22 Aug 2025 13:51:00 +0000
Message-ID: <435888.patch.a6d11d19683f@nixpkgs.nixlore.dev>
In-Reply-To: <435888@nixpkgs.nixlore.dev>
References: <435888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435888/commits/a6d11d19683f06e685dedfe39f76a94334271273
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hydra-check/package.nix | 30 +++++++++++++++++++++++--
 1 file changed, 28 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/hy/hydra-check/package.nix b/pkgs/by-name/hy/hydra-check/package.nix
index 4abb7354db7b..d5ae2cdbc7c8 100644
--- a/pkgs/by-name/hy/hydra-check/package.nix
+++ b/pkgs/by-name/hy/hydra-check/package.nix
@@ -7,9 +7,12 @@
   stdenv,
   installShellFiles,
   versionCheckHook,
+  testers,
+  curl,
+  cacert,
 }:
 
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage (finalAttrs: rec {
   pname = "hydra-check";
   version = "2.0.4";
 
@@ -53,6 +56,29 @@ rustPlatform.buildRustPackage rec {
 
   doInstallCheck = true;
 
+  passthru.tests.mainCommand =
+    testers.runCommand # allows internet access
+      {
+        name = "hydra-check-test";
+
+        # only runs the test when internet access is confirmed:
+        script = ''
+          set -e
+          if curl hydra.nixos.org > /dev/null; then
+            hydra-check
+          else
+            echo "no internet access, skipping test"
+          fi
+          touch $out
+        '';
+
+        nativeBuildInputs = [
+          finalAttrs.finalPackage
+          curl
+          cacert # for https connectivity
+        ];
+      };
+
   meta = {
     description = "Check hydra for the build status of a package";
     homepage = "https://github.com/nix-community/hydra-check";
@@ -65,4 +91,4 @@ rustPlatform.buildRustPackage rec {
     ];
     mainProgram = "hydra-check";
   };
-}
+})
