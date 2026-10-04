From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.pyfastnoiselite-ledfx: init at 0.0.9
Date: Sun, 04 Oct 2026 19:17:14 +0000
Message-ID: <570245.patch.ac9296162631@nixpkgs.nixlore.dev>
In-Reply-To: <570245@nixpkgs.nixlore.dev>
References: <570245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570245/commits/ac9296162631b7ee122cdc3fd76c50839423124f
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pyfastnoiselite-ledfx/default.nix         | 44 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyfastnoiselite-ledfx/default.nix

diff --git a/pkgs/development/python-modules/pyfastnoiselite-ledfx/default.nix b/pkgs/development/python-modules/pyfastnoiselite-ledfx/default.nix
new file mode 100644
index 000000000000..23d39c81c91b
--- /dev/null
+++ b/pkgs/development/python-modules/pyfastnoiselite-ledfx/default.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  buildPythonPackage,
+  cython,
+  fetchFromGitHub,
+  numpy,
+  pytestCheckHook,
+  setuptools,
+  setuptools-scm,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "pyfastnoiselite-ledfx";
+  version = "0.0.9";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "LedFx";
+    repo = "pyfastnoiselite-ledfx";
+    tag = "v${finalAttrs.version}";
+    fetchSubmodules = true;
+    hash = "sha256-FbE1nlCrMVEJZkWvPUtuz0MnDkQHEwCN5NUS2aNj8ic=";
+  };
+
+  build-system = [
+    cython
+    setuptools
+    setuptools-scm
+  ];
+
+  dependencies = [ numpy ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "pyfastnoiselite" ];
+
+  meta = {
+    description = "Wrapper for Auburns' FastNoise Lite noise generation library";
+    homepage = "https://github.com/LedFx/pyfastnoiselite-ledfx";
+    changelog = "https://github.com/LedFx/pyfastnoiselite-ledfx/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ SuperSandro2000 ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d93ba7ab504e..280427abab32 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14990,6 +14990,8 @@ self: super: with self; {
 
   pyfastnoiselite = callPackage ../development/python-modules/pyfastnoiselite { };
 
+  pyfastnoiselite-ledfx = callPackage ../development/python-modules/pyfastnoiselite-ledfx { };
+
   pyfatfs = callPackage ../development/python-modules/pyfatfs { };
 
   pyfaup-rs = callPackage ../development/python-modules/pyfaup-rs { };
