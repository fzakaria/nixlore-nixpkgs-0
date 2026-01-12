From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.tinygrad: add passthru.gpuCheck to runs tests on GPU
Date: Mon, 12 Jan 2026 17:06:48 +0000
Message-ID: <479427.patch.42d9ac497135@nixpkgs.nixlore.dev>
In-Reply-To: <479427@nixpkgs.nixlore.dev>
References: <479427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479427/commits/42d9ac4971357c9c42d746e3de9658cd5bac29d5
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/tinygrad/default.nix        | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/tinygrad/default.nix b/pkgs/development/python-modules/tinygrad/default.nix
index cf2992f7bc76..56c29e669db5 100644
--- a/pkgs/development/python-modules/tinygrad/default.nix
+++ b/pkgs/development/python-modules/tinygrad/default.nix
@@ -272,9 +272,21 @@ buildPythonPackage (finalAttrs: {
 
   __darwinAllowLocalNetworking = true;
 
-  passthru.tests = {
-    withCuda = tinygrad.override { cudaSupport = true; };
-    withRocm = tinygrad.override { rocmSupport = true; };
+  passthru = {
+    tests = {
+      withCuda = tinygrad.override { cudaSupport = true; };
+      withRocm = tinygrad.override { rocmSupport = true; };
+    };
+
+    gpuCheck = tinygrad.overridePythonAttrs (old: {
+      requiredSystemFeatures = [ "cuda" ];
+
+      pytestFlags = (old.pytestFlags or [ ]) ++ [
+        # When running in parallel, with GPU support, some tests become flaky:
+        # RuntimeError: Wait timeout: 30000 ms! (the signal is not set to 153, but 151)
+        "--maxprocesses=1"
+      ];
+    });
   };
 
   meta = {
