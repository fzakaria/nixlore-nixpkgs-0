From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.pydig: init at 0.4.0
Date: Thu, 09 Apr 2026 21:02:21 +0000
Message-ID: <508435.patch.99b6678490a0@nixpkgs.nixlore.dev>
In-Reply-To: <508435@nixpkgs.nixlore.dev>
References: <508435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508435/commits/99b6678490a0b9a7a3373cd2725052dc8e4371fe
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Python wrapper library for the 'dig' command line tool

https://github.com/leonsmith/pydig
---
 .../python-modules/pydig/default.nix          | 46 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 48 insertions(+)
 create mode 100644 pkgs/development/python-modules/pydig/default.nix

diff --git a/pkgs/development/python-modules/pydig/default.nix b/pkgs/development/python-modules/pydig/default.nix
new file mode 100644
index 000000000000..8cfea5037b59
--- /dev/null
+++ b/pkgs/development/python-modules/pydig/default.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  fetchpatch,
+  pkgs,
+  poetry-core,
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "pydig";
+  version = "0.4.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "leonsmith";
+    repo = "pydig";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-bNGqIEGPcd/TSTSDs2nGxBh60QI7sXRX9A0NVYflqPc=";
+  };
+
+  patches = [
+    # Switch to poetry-core, https://github.com/leonsmith/pydig/pull/21
+    (fetchpatch {
+      name = "switch-to-poetry-core.patch";
+      url = "https://github.com/leonsmith/pydig/commit/6e8ad99494b16084974c799db9afa020f1741886.patch";
+      hash = "sha256-KhVQICsR93n+EuCcGhj81lChB/gBSQWncg1PYyo0dlc=";
+    })
+  ];
+
+  build-system = [ poetry-core ];
+
+  dependencies = [ pkgs.dig ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "pydig" ];
+
+  meta = {
+    description = "Python wrapper library for the 'dig' command line tool";
+    homepage = "https://github.com/leonsmith/pydig";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 8350b4d38e44..03769eb63803 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13592,6 +13592,8 @@ self: super: with self; {
 
   pydiffx = callPackage ../development/python-modules/pydiffx { };
 
+  pydig = callPackage ../development/python-modules/pydig { };
+
   pydigiham = callPackage ../development/python-modules/pydigiham { };
 
   pydiscourse = callPackage ../development/python-modules/pydiscourse { };
