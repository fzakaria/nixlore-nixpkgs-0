From: "Kevin Deldycke" <kevin@deldycke.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] python3Packages.cloup: 3.1.0 -> 4.0.0
Date: Thu, 02 Apr 2026 22:12:01 +0000
Message-ID: <506145.patch.ae599316ee48@nixpkgs.nixlore.dev>
In-Reply-To: <506145@nixpkgs.nixlore.dev>
References: <506145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506145/commits/ae599316ee482fb8906b936a27ebda8cca014a1d
X-GitHub-Login: kdeldycke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/cloup/default.nix          | 36 +++++++++++--------
 1 file changed, 22 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/python-modules/cloup/default.nix b/pkgs/development/python-modules/cloup/default.nix
index da7da13f6665..d4c121f70ba9 100644
--- a/pkgs/development/python-modules/cloup/default.nix
+++ b/pkgs/development/python-modules/cloup/default.nix
@@ -1,32 +1,40 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
+  pythonOlder,
   pytestCheckHook,
   click,
-  setuptools-scm,
+  hatch-vcs,
+  hatchling,
+  typing-extensions,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "cloup";
-  version = "3.1.0";
+  version = "4.0.0";
   pyproject = true;
 
-  src = fetchPypi {
-    inherit (finalAttrs) pname version;
-    hash = "sha256-Y3weYo/pjz8gpeRNpZGnK0K/VNfUUnGQvzntX2SvdYU=";
+  src = fetchFromGitHub {
+    owner = "janluke";
+    repo = "cloup";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-sXJvGVw6TZoZ/tnalRDPyX9WN9GJg6PdiRYYRJYVMOE=";
   };
 
-  postPatch = ''
-    substituteInPlace setup.py \
-      --replace-fail "setuptools_scm<10" setuptools_scm
-  '';
+  build-system = [
+    hatch-vcs
+    hatchling
+  ];
 
-  build-system = [ setuptools-scm ];
+  dependencies = [ click ] ++ lib.optionals (pythonOlder "3.12") [ typing-extensions ];
 
-  dependencies = [ click ];
-
-  nativeCheckInputs = [ pytestCheckHook ];
+  nativeCheckInputs = [
+    pytestCheckHook
+    # tests/test_styling.py and tests/test_typing.py import it on every Python
+    # version, not only below the 3.12 the package needs it for.
+    typing-extensions
+  ];
 
   pythonImportsCheck = [ "cloup" ];
 
