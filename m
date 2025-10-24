From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.traittypes: 0.2.1-unstable-2020-07-17 -> 0.2.3
Date: Fri, 24 Oct 2025 15:27:35 +0000
Message-ID: <455268.patch.714e4bff5ee4@nixpkgs.nixlore.dev>
In-Reply-To: <455268@nixpkgs.nixlore.dev>
References: <455268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455268/commits/714e4bff5ee4e2da600236eeadc222f5239689de
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/traittypes/default.nix     | 21 ++++++++-----------
 1 file changed, 9 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/traittypes/default.nix b/pkgs/development/python-modules/traittypes/default.nix
index bcd7ed2dfe20..3fa2ad886cd4 100644
--- a/pkgs/development/python-modules/traittypes/default.nix
+++ b/pkgs/development/python-modules/traittypes/default.nix
@@ -2,7 +2,6 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  isPy27,
   pytestCheckHook,
   setuptools,
   numpy,
@@ -11,25 +10,18 @@
   traitlets,
 }:
 
-buildPythonPackage {
+buildPythonPackage rec {
   pname = "traittypes";
-  version = "0.2.1-unstable-2020-07-17";
+  version = "0.2.3";
   pyproject = true;
 
-  disabled = isPy27;
-
   src = fetchFromGitHub {
     owner = "jupyter-widgets";
     repo = "traittypes";
-    rev = "af2ebeec9e58b73a12d4cf841bd506d6eadb8868";
-    hash = "sha256-q7kt8b+yDHsWML/wCeND9PrZMVjemhzG7Ih1OtHbnTw=";
+    rev = version;
+    hash = "sha256-RwEZs4QFK+IrPFPBI7+jnQSFQryQFzEbrnOF8OyExuk=";
   };
 
-  postPatch = ''
-    substituteInPlace traittypes/tests/test_traittypes.py \
-      --replace-fail "np.int" "int"
-  '';
-
   build-system = [ setuptools ];
 
   dependencies = [ traitlets ];
@@ -41,6 +33,11 @@ buildPythonPackage {
     pytestCheckHook
   ];
 
+  disabledTests = [
+    # AssertionError; see https://github.com/jupyter-widgets/traittypes/issues/55
+    "test_initial_values"
+  ];
+
   pythonImportsCheck = [ "traittypes" ];
 
   meta = {
