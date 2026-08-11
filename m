From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pyjsparser: remove uneeded let block
Date: Tue, 11 Aug 2026 21:58:27 +0000
Message-ID: <551641.patch.6d602ca68363@nixpkgs.nixlore.dev>
In-Reply-To: <551641@nixpkgs.nixlore.dev>
References: <551641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551641/commits/6d602ca683634fa8193dce8b4b3d5d3de1d562a1
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyjsparser/default.nix     | 50 +++++++++----------
 1 file changed, 23 insertions(+), 27 deletions(-)

diff --git a/pkgs/development/python-modules/pyjsparser/default.nix b/pkgs/development/python-modules/pyjsparser/default.nix
index 4eec62e22e78..ef3e2c5db337 100644
--- a/pkgs/development/python-modules/pyjsparser/default.nix
+++ b/pkgs/development/python-modules/pyjsparser/default.nix
@@ -5,37 +5,33 @@
   pytestCheckHook,
   setuptools,
 }:
+buildPythonPackage {
+  pname = "pyjsparser";
+  version = "2.7.1";
+  pyproject = true;
 
-let
-  pyjsparser = buildPythonPackage {
-    pname = "pyjsparser";
-    version = "2.7.1";
-    pyproject = true;
-
-    src = fetchFromGitHub {
-      owner = "PiotrDabkowski";
-      repo = "pyjsparser";
-      rev = "5465d037b30e334cb0997f2315ec1e451b8ad4c1";
-      hash = "sha256-Hqay9/qsjUfe62U7Q79l0Yy01L2Bnj5xNs6427k3Br8=";
-    };
+  src = fetchFromGitHub {
+    owner = "PiotrDabkowski";
+    repo = "pyjsparser";
+    rev = "5465d037b30e334cb0997f2315ec1e451b8ad4c1";
+    hash = "sha256-Hqay9/qsjUfe62U7Q79l0Yy01L2Bnj5xNs6427k3Br8=";
+  };
 
-    build-system = [ setuptools ];
+  build-system = [ setuptools ];
 
-    nativeCheckInputs = [
-      pytestCheckHook
-    ];
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
 
-    # js2py is needed for tests but it's unmaintained and insecure
-    doCheck = false;
+  # js2py is needed for tests but it's unmaintained and insecure
+  doCheck = false;
 
-    pythonImportsCheck = [ "pyjsparser" ];
+  pythonImportsCheck = [ "pyjsparser" ];
 
-    meta = {
-      description = "Fast javascript parser (based on esprima.js)";
-      homepage = "https://github.com/PiotrDabkowski/pyjsparser";
-      license = lib.licenses.mit;
-      maintainers = with lib.maintainers; [ onny ];
-    };
+  meta = {
+    description = "Fast javascript parser (based on esprima.js)";
+    homepage = "https://github.com/PiotrDabkowski/pyjsparser";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ onny ];
   };
-in
-pyjsparser
+}
