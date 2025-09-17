From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] openbabel: enable tests
Date: Wed, 17 Sep 2025 20:06:51 +0000
Message-ID: <443853.patch.bcb952004eb3@nixpkgs.nixlore.dev>
In-Reply-To: <443853@nixpkgs.nixlore.dev>
References: <443853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443853/commits/bcb952004eb32d536fd13ed0e1aaf3dec932cdf8
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openbabel/package.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/by-name/op/openbabel/package.nix b/pkgs/by-name/op/openbabel/package.nix
index c6156cb93662..2b206e294c6a 100644
--- a/pkgs/by-name/op/openbabel/package.nix
+++ b/pkgs/by-name/op/openbabel/package.nix
@@ -16,6 +16,7 @@
   boost,
   maeparser,
   coordgenlibs,
+  ctestCheckHook,
 }:
 
 stdenv.mkDerivation {
@@ -54,12 +55,25 @@ stdenv.mkDerivation {
     coordgenlibs
   ];
 
+  nativeCheckInputs = [
+    ctestCheckHook
+  ];
+
   cmakeFlags = [
     (lib.cmakeBool "RUN_SWIG" true)
     (lib.cmakeBool "PYTHON_BINDINGS" true)
     (lib.cmakeFeature "PYTHON_INSTDIR" "${placeholder "out"}/${python3.sitePackages}")
   ];
 
+  disabledTests = [
+    "test_cifspacegroup_11"
+    "pybindtest_obconv_writers"
+  ];
+
+  doCheck = true;
+
+  dontUseNinjaCheck = true;
+
   meta = {
     description = "Toolbox designed to speak the many languages of chemical data";
     homepage = "http://openbabel.org";
