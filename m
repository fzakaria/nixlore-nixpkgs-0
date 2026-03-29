From: "Ivan Malison" <IvanMalison@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.subtitle-parser: init at 2.0.1
Date: Sun, 29 Mar 2026 20:49:40 +0000
Message-ID: <504804.patch.3aac71b41df0@nixpkgs.nixlore.dev>
In-Reply-To: <504804@nixpkgs.nixlore.dev>
References: <504804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504804/commits/3aac71b41df07a87f50047a536b3b257a5591a87
X-GitHub-Login: colonelpanic8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A parser for SRT and WebVTT subtitle files.
---
 .../subtitle-parser/default.nix               | 52 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 54 insertions(+)
 create mode 100644 pkgs/development/python-modules/subtitle-parser/default.nix

diff --git a/pkgs/development/python-modules/subtitle-parser/default.nix b/pkgs/development/python-modules/subtitle-parser/default.nix
new file mode 100644
index 000000000000..848eb50ee131
--- /dev/null
+++ b/pkgs/development/python-modules/subtitle-parser/default.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  poetry-core,
+  chardet,
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "subtitle-parser";
+  version = "2.0.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "remram44";
+    repo = "subtitle-parser";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-uqMedb/WSUaXUHccNTiin3S7V5dDMEaAxla/evIKU1E=";
+  };
+
+  build-system = [
+    poetry-core
+  ];
+
+  # Upstream caps chardet at <6; only chardet.UniversalDetector is used and it
+  # is unchanged in 6.x.
+  pythonRelaxDeps = [ "chardet" ];
+
+  dependencies = [
+    chardet
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  enabledTestPaths = [
+    "tests.py"
+  ];
+
+  pythonImportsCheck = [ "subtitle_parser" ];
+
+  meta = {
+    homepage = "https://github.com/remram44/subtitle-parser";
+    changelog = "https://raw.githubusercontent.com/remram44/subtitle-parser/refs/tags/${finalAttrs.src.tag}/CHANGELOG.md";
+    description = "Parser for SRT and WebVTT subtitle files";
+    longDescription = "This is a simple Python library for parsing subtitle files in SRT or WebVTT format.";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.imalison ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5224eda2e7d9..b92cec1dc7b5 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -19697,6 +19697,8 @@ self: super: with self; {
 
   subprocess4 = callPackage ../development/python-modules/subprocess4 { };
 
+  subtitle-parser = callPackage ../development/python-modules/subtitle-parser { };
+
   subzerod = callPackage ../development/python-modules/subzerod { };
 
   succulent = callPackage ../development/python-modules/succulent { };
