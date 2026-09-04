From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/14] python3Packages.jax: passthru cleanup
Date: Fri, 04 Sep 2026 20:46:21 +0000
Message-ID: <560004.patch.7c972426ccd9@nixpkgs.nixlore.dev>
In-Reply-To: <560004@nixpkgs.nixlore.dev>
References: <560004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560004/commits/7c972426ccd9495e65454f6867f768d45015a1df
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/jax/default.nix            | 21 ++++++++++---------
 1 file changed, 11 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/jax/default.nix b/pkgs/development/python-modules/jax/default.nix
index 124a849b8556..355f48fb657f 100644
--- a/pkgs/development/python-modules/jax/default.nix
+++ b/pkgs/development/python-modules/jax/default.nix
@@ -175,19 +175,20 @@ buildPythonPackage (finalAttrs: {
   # Run these tests with eg
   #
   #   NIXPKGS_ALLOW_UNFREE=1 nixglhost -- nix run --impure .#python3Packages.jax.passthru.tests.test_cuda_jaxlibBin
-  passthru.tests = {
-    # jaxlib-build is broken as of 2024-12-20
-    # test_cuda_jaxlibSource = callPackage ./test-cuda.nix {
-    #   jax = jax.override { jaxlib = jaxlib-build; };
-    # };
-    test_cuda_jaxlibBin = callPackage ./test-cuda.nix {
-      jax = jax.override { jaxlib = jaxlib-bin; };
+  passthru = {
+    tests = {
+      # jaxlib-build is broken as of 2024-12-20
+      # test_cuda_jaxlibSource = callPackage ./test-cuda.nix {
+      #   jax = jax.override { jaxlib = jaxlib-build; };
+      # };
+      test_cuda_jaxlibBin = callPackage ./test-cuda.nix {
+        jax = jax.override { jaxlib = jaxlib-bin; };
+      };
+      # updater fails to pick the correct branch
+      skipBulkUpdate = true;
     };
   };
 
-  # updater fails to pick the correct branch
-  passthru.skipBulkUpdate = true;
-
   meta = {
     description = "Source-built JAX frontend: differentiate, compile, and transform Numpy code";
     homepage = "https://github.com/jax-ml/jax";
