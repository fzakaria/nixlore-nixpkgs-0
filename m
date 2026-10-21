From: "Marie Ramlow" <marie@marie.cologne>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.ratarmountcore: 0.10.1 -> 0.11.1
Date: Wed, 21 Oct 2026 12:37:03 +0000
Message-ID: <576818.patch.25e6c983186a@nixpkgs.nixlore.dev>
In-Reply-To: <576818@nixpkgs.nixlore.dev>
References: <576818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576818/commits/25e6c983186adda0f5e54f588f47539af7b5d679
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ratarmountcore/default.nix | 20 ++++++++++++-------
 1 file changed, 13 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/ratarmountcore/default.nix b/pkgs/development/python-modules/ratarmountcore/default.nix
index 865014c7067a..70a909c31b6e 100644
--- a/pkgs/development/python-modules/ratarmountcore/default.nix
+++ b/pkgs/development/python-modules/ratarmountcore/default.nix
@@ -11,33 +11,35 @@
   writableTmpDirAsHomeHook,
   rapidgzip,
   rarfile,
-  setuptools,
+  setuptools_80,
   zstandard, # Python bindings
   zstd, # System tool
+  pypdf,
+  pillow,
 }:
 
 buildPythonPackage rec {
   pname = "ratarmountcore";
-  version = "0.10.1";
+  version = "0.11.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mxmlnkn";
     repo = "ratarmount";
     tag = "core-v${version}";
-    hash = "sha256-7xknOpJIjXMr7Z7JD3Jn3oma63hbEZcj/1zQ6FAp5aA=";
+    hash = "sha256-ScGmLLQPKt80fzNZgwRlsnHKK1DdmlXjOgjxv6hUb0E=";
     fetchSubmodules = true;
   };
 
   sourceRoot = "${src.name}/core";
 
   postPatch = ''
-    substituteInPlace tests/test_AutoMountLayer.py \
-      --replace-fail 'f"tests/{name}.tgz.tgz.gz"' 'os.path.join(os.path.dirname(__file__), f"../../tests/{name}.tgz.tgz.gz")' \
-      --replace-fail 'copy_test_file("tests/double-compressed-nested-tar.tgz.tgz")' 'copy_test_file(os.path.join(os.path.dirname(__file__), "../../tests/double-compressed-nested-tar.tgz.tgz"))'
+    substituteInPlace tests/test_formats.py --replace-fail \
+      '"tests/single-file.tar"' \
+      '"single-file.tar"' \
   '';
 
-  build-system = [ setuptools ];
+  build-system = [ setuptools_80 ];
 
   optional-dependencies = {
     full = [
@@ -53,6 +55,10 @@ buildPythonPackage rec {
     rar = [ rarfile ];
     xz = [ python-xz ];
     zstd = [ indexed-zstd ];
+    pdf = [
+      pypdf
+      pillow
+    ];
   };
 
   nativeCheckInputs = [
