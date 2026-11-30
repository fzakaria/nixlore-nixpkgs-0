From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.bidict: 0.23.1 -> 0.24.1
Date: Mon, 30 Nov 2026 18:43:20 +0000
Message-ID: <595706.patch.04936956e109@nixpkgs.nixlore.dev>
In-Reply-To: <595706@nixpkgs.nixlore.dev>
References: <595706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595706/commits/04936956e1095a9fac2b58afccf1208435ea0ad1
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/bidict/default.nix         | 35 ++++++++++---------
 1 file changed, 18 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/python-modules/bidict/default.nix b/pkgs/development/python-modules/bidict/default.nix
index 36adcc56a3a2..91ba5147707c 100644
--- a/pkgs/development/python-modules/bidict/default.nix
+++ b/pkgs/development/python-modules/bidict/default.nix
@@ -2,44 +2,45 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  setuptools,
   hypothesis,
   pytest-xdist,
   pytestCheckHook,
+  sortedcollections,
+  sortedcontainers,
+  ty,
   typing-extensions,
-  wheel,
+  uv-build,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "bidict";
-  version = "0.23.1";
+  version = "0.24.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jab";
     repo = "bidict";
-    tag = "v${version}";
-    hash = "sha256-WE0YaRT4a/byvU2pzcByuf1DfMlOpYA9i0PPrKXsS+M=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-usY8oJoU72IXS1Um46Eir1aHGjZRuwipHAQ6uACyJEg=";
   };
 
-  build-system = [
-    setuptools
-    wheel
-  ];
+  build-system = [ uv-build ];
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "uv_build>=0.8.13,<0.12" "uv_build"
+  '';
 
   nativeCheckInputs = [
     hypothesis
     pytest-xdist
     pytestCheckHook
+    sortedcollections
+    sortedcontainers
+    ty
     typing-extensions
   ];
 
-  # Remove the bundled pytest.ini, which adds options to run additional integration
-  # tests that are overkill for our purposes.
-  preCheck = ''
-    rm pytest.ini
-  '';
-
   pythonImportsCheck = [ "bidict" ];
 
   meta = {
@@ -52,4 +53,4 @@ buildPythonPackage rec {
       jakewaksbaum
     ];
   };
-}
+})
