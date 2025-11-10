From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.mathics3-scanner: init at 10.0.1
Date: Mon, 10 Nov 2025 20:51:16 +0000
Message-ID: <460470.patch.3132b0b6f9d3@nixpkgs.nixlore.dev>
In-Reply-To: <460470@nixpkgs.nixlore.dev>
References: <460470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460470/commits/3132b0b6f9d35c872a1b91228736e4979f0f180c
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../mathics3-scanner/default.nix              | 64 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 66 insertions(+)
 create mode 100644 pkgs/development/python-modules/mathics3-scanner/default.nix

diff --git a/pkgs/development/python-modules/mathics3-scanner/default.nix b/pkgs/development/python-modules/mathics3-scanner/default.nix
new file mode 100644
index 000000000000..be3b2b2922d6
--- /dev/null
+++ b/pkgs/development/python-modules/mathics3-scanner/default.nix
@@ -0,0 +1,64 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildPythonPackage,
+  click,
+  pyyaml,
+  setuptools,
+  chardet,
+  ujson,
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "mathics3-scanner";
+  version = "10.0.1";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "Mathics3";
+    repo = "mathics-scanner";
+    tag = finalAttrs.version;
+    hash = "sha256-bZcmpxds8DK/IxnzlqKq0uhtodUyrPQQY0LZpGhbSdU=";
+  };
+
+  # Tagged sources carry a development version
+  postPatch = ''
+    substituteInPlace mathics_scanner/version.py \
+      --replace-fail '"${finalAttrs.version}.dev0"' '"${finalAttrs.version}"'
+  '';
+
+  build-system = [
+    click
+    pyyaml
+    setuptools
+  ];
+
+  dependencies = [
+    chardet
+    click
+    pyyaml
+  ];
+
+  optional-dependencies = {
+    full = [ ujson ];
+  };
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  disabledTestPaths = [
+    # Requires mathics3, which depends on this package
+    "test/test_mathics_precedence.py"
+  ];
+
+  pythonImportsCheck = [ "mathics_scanner" ];
+
+  meta = {
+    description = "Character Tables and Tokenizer for Mathics3 and the Wolfram Language";
+    homepage = "https://github.com/Mathics3/mathics-scanner";
+    changelog = "https://github.com/Mathics3/mathics-scanner/blob/${finalAttrs.src.tag}/CHANGES.rst";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ yiyu ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 96c82a2753e8..a4f3916addb0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10600,6 +10600,8 @@ self: super: with self; {
 
   materialyoucolor = callPackage ../development/python-modules/materialyoucolor { };
 
+  mathics3-scanner = callPackage ../development/python-modules/mathics3-scanner { };
+
   mathutils = callPackage ../development/python-modules/mathutils { };
 
   matplotlib = callPackage ../development/python-modules/matplotlib {
