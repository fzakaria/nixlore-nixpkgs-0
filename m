From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.torchvision: add a lib output to expose the cpp library
Date: Tue, 19 Aug 2025 13:25:49 +0000
Message-ID: <434993.patch.baccbc871702@nixpkgs.nixlore.dev>
In-Reply-To: <434993@nixpkgs.nixlore.dev>
References: <434993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434993/commits/baccbc8717023370884226a665acbe1bc2b7e7a7
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: SomeoneSerge <else@someonex.net>
---
 .../python-modules/torchvision/default.nix       | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/pkgs/development/python-modules/torchvision/default.nix b/pkgs/development/python-modules/torchvision/default.nix
index 7c7f00a72f1c..2c012e6c674f 100644
--- a/pkgs/development/python-modules/torchvision/default.nix
+++ b/pkgs/development/python-modules/torchvision/default.nix
@@ -6,10 +6,12 @@
   buildPythonPackage,
   darwinMinVersionHook,
   fetchFromGitHub,
+  python,
 
   # nativeBuildInputs
   libpng,
   ninja,
+  removeReferencesTo,
   which,
 
   # buildInputs
@@ -37,6 +39,11 @@ buildPythonPackage {
 
   stdenv = torch.stdenv;
 
+  outputs = [
+    "out" # output standard python package
+    "lib" # output libtorchvision libraries
+  ];
+
   src = fetchFromGitHub {
     owner = "pytorch";
     repo = "vision";
@@ -47,6 +54,7 @@ buildPythonPackage {
   nativeBuildInputs = [
     libpng
     ninja
+    removeReferencesTo
     which
   ]
   ++ lib.optionals cudaSupport [ cudaPackages.cuda_nvcc ];
@@ -95,6 +103,14 @@ buildPythonPackage {
     py.test test --ignore=test/test_datasets_download.py
   '';
 
+  postInstall = ''
+    find "$out/${python.sitePackages}/torchvision" -type f -exec remove-references-to -t ${stdenv.cc} '{}' +
+
+    mkdir -p "''${!outputLib}/lib"
+    mv $out/${python.sitePackages}/torchvision/*.so $lib/lib/
+    ln -s $lib/lib/*.so $out/${python.sitePackages}/torchvision/
+  '';
+
   meta = {
     description = "PyTorch vision library";
     homepage = "https://pytorch.org/";
