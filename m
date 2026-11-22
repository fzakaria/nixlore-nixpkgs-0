From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.py-svg-hush: init at 0.3.0
Date: Sun, 22 Nov 2026 21:11:18 +0000
Message-ID: <591853.patch.1380d113cb23@nixpkgs.nixlore.dev>
In-Reply-To: <591853@nixpkgs.nixlore.dev>
References: <591853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591853/commits/1380d113cb238723910a823a6716592beac183e5
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/py-svg-hush/default.nix    | 50 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 52 insertions(+)
 create mode 100644 pkgs/development/python-modules/py-svg-hush/default.nix

diff --git a/pkgs/development/python-modules/py-svg-hush/default.nix b/pkgs/development/python-modules/py-svg-hush/default.nix
new file mode 100644
index 000000000000..ea8e97d1bc7b
--- /dev/null
+++ b/pkgs/development/python-modules/py-svg-hush/default.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  rustPlatform,
+
+  # build-system
+  cargo,
+  rustc,
+
+  # tests
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "py-svg-hush";
+  version = "0.3.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "jams2";
+    repo = "py-svg-hush";
+    tag = "v${version}";
+    hash = "sha256-UlPB746UyIexiOp/YSrf4yIF1BvegXv0Hk84k1m34LU=";
+  };
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit pname version src;
+    hash = "sha256-+uanZUeCdchcD/GU9Y61//TdzPQizWrEqyzNMoA8Gis=";
+  };
+
+  build-system = [
+    cargo
+    rustPlatform.cargoSetupHook
+    rustPlatform.maturinBuildHook
+    rustc
+  ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "py_svg_hush" ];
+
+  meta = {
+    description = "Python bindings for svg-hush, a tool to sanitize SVG files";
+    homepage = "https://github.com/jams2/py-svg-hush";
+    changelog = "https://github.com/jams2/py-svg-hush/blob/${src.tag}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.onny ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a6c7a7b0cc87..4f5843da1146 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14637,6 +14637,8 @@ self: super: with self; {
 
   py-sucks = callPackage ../development/python-modules/py-sucks { };
 
+  py-svg-hush = callPackage ../development/python-modules/py-svg-hush { };
+
   py-synologydsm-api = callPackage ../development/python-modules/py-synologydsm-api { };
 
   py-tes = callPackage ../development/python-modules/py-tes { };
