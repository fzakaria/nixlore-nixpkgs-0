From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.python-resize-image: init at 1.1.20
Date: Mon, 08 Jun 2026 21:10:37 +0000
Message-ID: <529666.patch.d8a6f4c86218@nixpkgs.nixlore.dev>
In-Reply-To: <529666@nixpkgs.nixlore.dev>
References: <529666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529666/commits/d8a6f4c862182443f7e69e6c6be34791a94b4bf6
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-resize-image/default.nix           | 43 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/development/python-modules/python-resize-image/default.nix

diff --git a/pkgs/development/python-modules/python-resize-image/default.nix b/pkgs/development/python-modules/python-resize-image/default.nix
new file mode 100644
index 000000000000..f0e272b7e8d9
--- /dev/null
+++ b/pkgs/development/python-modules/python-resize-image/default.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+  pillow,
+  requests,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "python-resize-image";
+  version = "1.1.20";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit (finalAttrs) pname version;
+    hash = "sha256-sFXauRnWI+zo7JUmLUvb8AbLGhDoGOmzYiHIsYhfmSI=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    pillow
+    requests
+  ];
+
+  pythonImportsCheck = [
+    "resizeimage"
+  ];
+
+  doCheck = false; # sdist missing test artifact
+
+  __structuredAttrs = true;
+
+  meta = {
+    description = "Python package to easily resize images";
+    homepage = "https://pypi.org/project/python-resize-image";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ hexa ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0b679e3516fd..c6c84a1a73ee 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16201,6 +16201,8 @@ self: super: with self; {
 
   python-registry = callPackage ../development/python-modules/python-registry { };
 
+  python-resize-image = callPackage ../development/python-modules/python-resize-image { };
+
   python-ripple-api = callPackage ../development/python-modules/python-ripple-api { };
 
   python-roborock = callPackage ../development/python-modules/python-roborock { };
