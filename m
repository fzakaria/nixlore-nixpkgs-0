From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.tensorflow: mark unsupported configuration as broken
Date: Tue, 25 Aug 2026 14:33:27 +0000
Message-ID: <556423.patch.14acf319432d@nixpkgs.nixlore.dev>
In-Reply-To: <556423@nixpkgs.nixlore.dev>
References: <556423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556423/commits/14acf319432d49df1a8f758f9ff65d289f8c17f2
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/tensorflow/bin.nix | 15 ++++++---------
 1 file changed, 6 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/tensorflow/bin.nix b/pkgs/development/python-modules/tensorflow/bin.nix
index 23d61c163664..8bdde2a34e6e 100644
--- a/pkgs/development/python-modules/tensorflow/bin.nix
+++ b/pkgs/development/python-modules/tensorflow/bin.nix
@@ -51,20 +51,17 @@ let
   inherit (cudaPackages) cudatoolkit cudnn;
 
   isCudaJetson = cudaSupport && cudaPackages.flags.isJetsonBuild;
+
+  pyVerNoDot = lib.strings.stringAsChars (x: lib.optionalString (x != ".") x) python.pythonVersion;
+  cuda = lib.optionalString cudaSupport (if isCudaJetson then "_jetson" else "_gpu");
+  key = "${stdenv.system}_${pyVerNoDot}${cuda}";
 in
 buildPythonPackage (finalAttrs: {
   pname = "tensorflow" + lib.optionalString cudaSupport "-gpu";
   version = packages."${"version" + lib.optionalString isCudaJetson "_jetson"}";
   format = "wheel";
 
-  src =
-    let
-      pyVerNoDot = lib.strings.stringAsChars (x: lib.optionalString (x != ".") x) python.pythonVersion;
-      platform = stdenv.system;
-      cuda = lib.optionalString cudaSupport (if isCudaJetson then "_jetson" else "_gpu");
-      key = "${platform}_${pyVerNoDot}${cuda}";
-    in
-    fetchurl (packages.${key} or (throw "tensorflow-bin: unsupported configuration: ${key}"));
+  src = fetchurl (packages.${key} or (throw "tensorflow-bin: unsupported configuration: ${key}"));
 
   buildInputs = [ llvmPackages.openmp ];
 
@@ -241,6 +238,6 @@ buildPythonPackage (finalAttrs: {
     license = lib.licenses.asl20;
     maintainers = [ ];
     # unsupported combination
-    broken = stdenv.hostPlatform.isDarwin && cudaSupport;
+    broken = stdenv.hostPlatform.isDarwin && cudaSupport || !(packages ? ${key});
   };
 })
