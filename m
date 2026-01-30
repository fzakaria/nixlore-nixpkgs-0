From: "Jasper Chan" <jasperchan515@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] python3Packages.cutie: init at 0.3.2
Date: Fri, 30 Jan 2026 22:04:17 +0000
Message-ID: <485482.patch.529c164eab95@nixpkgs.nixlore.dev>
In-Reply-To: <485482@nixpkgs.nixlore.dev>
References: <485482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485482/commits/529c164eab959438d68274645b5e399ecd71fe26
X-GitHub-Login: Gigahawk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/cutie/default.nix          | 61 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 63 insertions(+)
 create mode 100644 pkgs/development/python-modules/cutie/default.nix

diff --git a/pkgs/development/python-modules/cutie/default.nix b/pkgs/development/python-modules/cutie/default.nix
new file mode 100644
index 000000000000..60025fa60a4c
--- /dev/null
+++ b/pkgs/development/python-modules/cutie/default.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  setuptools,
+
+  # dependencies
+  readchar,
+  colorama,
+
+  # tests
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "cutie";
+  version = "0.3.2";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "kamik423";
+    repo = "cutie";
+    tag = finalAttrs.version;
+    hash = "sha256-Z9GNvTrCgb+EDqlhHcOjn78Pli0Uc1HuVN2FrjTQobs=";
+  };
+
+  # https://docs.python.org/3/whatsnew/3.12.html#whatsnew312-removed-imp
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace-fail "import imp" "import types" \
+      --replace-fail \
+        'cutie = imp.new_module("cutie")' \
+        'cutie = types.ModuleType("cutie")'
+  '';
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    colorama
+    readchar
+  ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "cutie" ];
+
+  meta = {
+    description = "Command line User Tools for Input Easification";
+    homepage = "https://github.com/kamik423/cutie";
+    changelog = "https://github.com/kamik423/cutie/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      gigahawk
+    ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 33eb3cf94660..de72f0a01754 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3452,6 +3452,8 @@ self: super: with self; {
 
   cut-cross-entropy = callPackage ../development/python-modules/cut-cross-entropy { };
 
+  cutie = callPackage ../development/python-modules/cutie { };
+
   cv2-enumerate-cameras = callPackage ../development/python-modules/cv2-enumerate-cameras { };
 
   cvelib = callPackage ../development/python-modules/cvelib { };
