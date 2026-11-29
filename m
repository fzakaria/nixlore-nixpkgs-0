From: "Troels Henriksen" <athas@sigkill.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mlkit: 4.7.23 -> 4.7.27
Date: Sun, 29 Nov 2026 14:58:49 +0000
Message-ID: <595069.patch.1c567309406f@nixpkgs.nixlore.dev>
In-Reply-To: <595069@nixpkgs.nixlore.dev>
References: <595069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595069/commits/1c567309406f1a3bea2fa72488aea511cbd86085
X-GitHub-Login: athas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ml/mlkit/package.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ml/mlkit/package.nix b/pkgs/by-name/ml/mlkit/package.nix
index f88dfa2cd6fc..c12ab7b51f35 100644
--- a/pkgs/by-name/ml/mlkit/package.nix
+++ b/pkgs/by-name/ml/mlkit/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "mlkit";
-  version = "4.7.23";
+  version = "4.7.27";
 
   src = fetchFromGitHub {
     owner = "melsman";
     repo = "mlkit";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-8jixqrDWlO56ec/atLzOwXJeGPJDgXCARiIwsfVpKRo=";
+    hash = "sha256-d2i/3rReFMbruN4Bt9O5JzX1Lb9ca4IPWskzunzwCuk=";
   };
 
   nativeBuildInputs = [
@@ -42,12 +42,13 @@ stdenv.mkDerivation (finalAttrs: {
   # Since the test suite is available in `$out/share/mlkit/test`, we must disable this check.
   dontCheckForBrokenSymlinks = true;
 
+  # Override hardcoded SHELL=/bin/bash in testing Makefile.
   checkPhase = ''
     runHook preCheck
     echo ==== Running MLKit test suite: test ====
-    make -C test_dev test
+    make -C test_dev test SHELL=${stdenv.shell}
     echo ==== Running MLKit test suite: test_prof ====
-    make -C test_dev test_prof
+    make -C test_dev test_prof SHELL=${stdenv.shell}
     echo ==== Running Barry test suite ====
     make -C test/barry
     runHook postCheck
