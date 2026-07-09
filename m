From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python3Packages.openccu-loom-types: init at 0.1.52
Date: Thu, 09 Jul 2026 02:18:27 +0000
Message-ID: <539795.patch.a837d7e312b8@nixpkgs.nixlore.dev>
In-Reply-To: <539795@nixpkgs.nixlore.dev>
References: <539795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539795/commits/a837d7e312b86c99affba3856d343656cf2ffc54
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../openccu-loom-types/default.nix            | 43 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/development/python-modules/openccu-loom-types/default.nix

diff --git a/pkgs/development/python-modules/openccu-loom-types/default.nix b/pkgs/development/python-modules/openccu-loom-types/default.nix
new file mode 100644
index 000000000000..c61cccc380f5
--- /dev/null
+++ b/pkgs/development/python-modules/openccu-loom-types/default.nix
@@ -0,0 +1,43 @@
+{
+  buildPythonPackage,
+  datamodel-code-generator,
+  fetchFromGitHub,
+  lib,
+  pydantic,
+  pytestCheckHook,
+  setuptools,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "openccu-loom-types";
+  version = "0.1.52";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "SukramJ";
+    repo = "openccu-loom-types";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-cdQvGvOc8RZJ5riWHeRkY07RWu6z9kDYCVSC3+tWPPA=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    pydantic
+  ];
+
+  pythonImportsCheck = [ "openccu_loom_types" ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  meta = {
+    changelog = "https://github.com/SukramJ/openccu-loom-types/blob/${finalAttrs.src.tag}/changelog.md";
+    description = "Generated Pydantic / enum types for the openccu-loom REST + WebSocket contract";
+    homepage = "https://github.com/SukramJ/openccu-loom-types";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.dotlambda ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 498b2badb153..c60d32a31471 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12163,6 +12163,8 @@ self: super: with self; {
 
   openccu-data = callPackage ../development/python-modules/openccu-data { };
 
+  openccu-loom-types = callPackage ../development/python-modules/openccu-loom-types { };
+
   opencensus = callPackage ../development/python-modules/opencensus { };
 
   opencensus-context = callPackage ../development/python-modules/opencensus-context { };
