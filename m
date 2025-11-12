From: "Markus Theil" <theil.markus@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] botan3: optionally expose botan-test and test vectors
Date: Wed, 12 Nov 2025 10:24:04 +0000
Message-ID: <460893.patch.dc52cea1cdfb@nixpkgs.nixlore.dev>
In-Reply-To: <460893@nixpkgs.nixlore.dev>
References: <460893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460893/commits/dc52cea1cdfb8f2028e3b14c267cd9cfb32ca469
X-GitHub-Login: thillux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This binary together with its test-vectors can be used
to perform self-tests of botan before its first usage
in applications (necessary in some regulated environments).

Signed-off-by: Markus Theil <theil.markus@gmail.com>
---
 pkgs/by-name/bo/botan3/package.nix | 27 ++++++++++++++++++++++-----
 1 file changed, 22 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/bo/botan3/package.nix b/pkgs/by-name/bo/botan3/package.nix
index 04fdafff9153..696f35ff814b 100644
--- a/pkgs/by-name/bo/botan3/package.nix
+++ b/pkgs/by-name/bo/botan3/package.nix
@@ -21,6 +21,9 @@
   # useful, but have to disable tests for now, as /dev/tpmrm0 is not accessible
   withTpm2 ? false,
   policy ? null,
+  # create additional "selftests" output and put botan-test binary together with
+  # test vectors there. Useful to perform initial botan self-tests before using it
+  exposeSelftests ? false,
 }@args:
 
 assert lib.assertOneOf "policy" policy [
@@ -65,6 +68,9 @@ stdenv.mkDerivation (finalAttrs: {
     "dev"
     "doc"
     "man"
+  ]
+  ++ lib.optionals exposeSelftests [
+    "selftests"
   ];
 
   src = fetchurl {
@@ -102,7 +108,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildTargets = [
     "cli"
   ]
-  ++ lib.optionals finalAttrs.finalPackage.doCheck [ "tests" ]
+  ++ lib.optionals (finalAttrs.finalPackage.doCheck || exposeSelftests) [ "tests" ]
   ++ lib.optionals static [ "static" ]
   ++ lib.optionals (!static) [ "shared" ];
 
@@ -156,10 +162,21 @@ stdenv.mkDerivation (finalAttrs: {
     fi
   '';
 
-  postInstall = ''
-    cd "$out"/lib/pkgconfig
-    ln -s botan-*.pc botan.pc || true
-  '';
+  postInstall =
+    lib.optionalString exposeSelftests ''
+      mkdir -p $selftests/bin
+      install -Dpm755 -D botan-test $selftests/bin/botan-test
+
+      # don't copy leading source folder structure
+      pushd src/tests/data &> /dev/null
+      find . -type d -exec install -d $selftests/test-data/{} \;
+      find . -type f -exec install -Dpm644 {} $selftests/test-data/{} \;
+      popd &> /dev/null
+    ''
+    + ''
+      cd "$out"/lib/pkgconfig
+      ln -s botan-*.pc botan.pc || true
+    '';
 
   doCheck = true;
 
