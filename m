From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.dextrace: init at 26.9.1
Date: Fri, 20 Nov 2026 19:15:05 +0000
Message-ID: <590968.patch.74e246420595@nixpkgs.nixlore.dev>
In-Reply-To: <590968@nixpkgs.nixlore.dev>
References: <590968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590968/commits/74e246420595bc503d375ad86f8dcf3d1da23f25
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Module for Android APK/DEX parsing and call-tracing

https://github.com/ev-flow/DexTrace
---
 .../python-modules/dextrace/default.nix       | 44 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/development/python-modules/dextrace/default.nix

diff --git a/pkgs/development/python-modules/dextrace/default.nix b/pkgs/development/python-modules/dextrace/default.nix
new file mode 100644
index 000000000000..56847a0f62f1
--- /dev/null
+++ b/pkgs/development/python-modules/dextrace/default.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  nix-update-script,
+  pytest-cov-stub,
+  pytestCheckHook,
+  setuptools,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "dextrace";
+  version = "26.9.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "ev-flow";
+    repo = "DexTrace";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-4nayjwXK3I8APPuHPmMzvSSf0DSqssFObUnD5SVQPAA=";
+  };
+
+  build-system = [ setuptools ];
+
+  nativeCheckInputs = [
+    pytest-cov-stub
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "dextrace" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Module for Android APK/DEX parsing and call-tracing";
+    homepage = "https://github.com/ev-flow/DexTrace";
+    changelog = "https://github.com/ev-flow/DexTrace/releases/tag/${finalAttrs.src.tag}";
+    license = with lib.licenses; [
+      gpl3Only
+      gpl3Plus
+    ];
+    maintainers = with lib.maintainers; [ fab ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 03a621b44b03..e0415c80761c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4434,6 +4434,8 @@ self: super: with self; {
 
   devtools = callPackage ../development/python-modules/devtools { };
 
+  dextrace = callPackage ../development/python-modules/dextrace { };
+
   dfdiskcache = callPackage ../development/python-modules/dfdiskcache { };
 
   dfir-ntfs = callPackage ../development/python-modules/dfir_ntfs { };
