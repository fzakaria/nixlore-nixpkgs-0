From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.esp-pylib: init at 1.1.4
Date: Mon, 07 Sep 2026 20:01:25 +0000
Message-ID: <561006.patch.2c61e4f800ab@nixpkgs.nixlore.dev>
In-Reply-To: <561006@nixpkgs.nixlore.dev>
References: <561006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561006/commits/2c61e4f800abf79e5443b2405474b4889bd03860
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/esp-pylib/default.nix      | 59 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 61 insertions(+)
 create mode 100644 pkgs/development/python-modules/esp-pylib/default.nix

diff --git a/pkgs/development/python-modules/esp-pylib/default.nix b/pkgs/development/python-modules/esp-pylib/default.nix
new file mode 100644
index 000000000000..10e68bfda25b
--- /dev/null
+++ b/pkgs/development/python-modules/esp-pylib/default.nix
@@ -0,0 +1,59 @@
+{
+  buildPythonPackage,
+  click,
+  fetchFromGitHub,
+  lib,
+  pyserial,
+  pytestCheckHook,
+  rich,
+  rich-click,
+  setuptools,
+  websockets,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "esp-pylib";
+  version = "1.1.4";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "espressif";
+    repo = "esp-pylib";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-anos6sLybT6HQXslFpmRl6+0gF1OjrQqe3UAPbgcTYI=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    rich
+  ];
+
+  optional-dependencies = {
+    cli = [
+      click
+      rich-click
+    ];
+    ide = [
+      websockets
+    ];
+    serial = [
+      pyserial
+    ];
+  };
+
+  pythonImportsCheck = [ "esp_pylib" ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ]
+  ++ lib.concatAttrValues finalAttrs.passthru.optional-dependencies;
+
+  meta = {
+    changelog = "https://github.com/espressif/esp-pylib/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    description = "Python library for logging, utils and constants for Espressif Systems' Python projects";
+    homepage = "https://github.com/espressif/esp-pylib";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.dotlambda ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 571ac8bf8356..ebd7b661ecb6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5609,6 +5609,8 @@ self: super: with self; {
 
   esp-idf-size = callPackage ../development/python-modules/esp-idf-size { };
 
+  esp-pylib = callPackage ../development/python-modules/esp-pylib { };
+
   espeak-phonemizer = callPackage ../development/python-modules/espeak-phonemizer { };
 
   esper = callPackage ../development/python-modules/esper { };
