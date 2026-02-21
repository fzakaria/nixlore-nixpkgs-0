From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] microhs: add updateScript
Date: Sat, 21 Feb 2026 21:10:21 +0000
Message-ID: <492865.patch.33f4a16f2033@nixpkgs.nixlore.dev>
In-Reply-To: <492865@nixpkgs.nixlore.dev>
References: <492865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492865/commits/33f4a16f20330b2c7aafc70a78adc291f59b41ad
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/microhs/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mi/microhs/package.nix b/pkgs/by-name/mi/microhs/package.nix
index 3aaaec27e286..fe115366c11f 100644
--- a/pkgs/by-name/mi/microhs/package.nix
+++ b/pkgs/by-name/mi/microhs/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   lib,
   writableTmpDirAsHomeHook,
-  writeTextDir,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -29,8 +29,11 @@ stdenv.mkDerivation (finalAttrs: {
   # The MicroCabal that is installed by `make install` is pregenerated, does not respect MCABAL above, and so is not useable
   postInstall = "rm $out/bin/mcabal";
 
-  passthru.tests = {
-    hello-world = callPackage ./test-hello-world.nix { microhs = finalAttrs.finalPackage; };
+  passthru = {
+    updateScript = nix-update-script { };
+    tests = {
+      hello-world = callPackage ./test-hello-world.nix { microhs = finalAttrs.finalPackage; };
+    };
   };
 
   meta = {
