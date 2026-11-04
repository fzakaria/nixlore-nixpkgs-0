From: "Nima Kalantar" <nima.kalantar@focusrite.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python3Packages.hassette-wire: init at 0.66.0
Date: Wed, 04 Nov 2026 00:25:41 +0000
Message-ID: <582923.patch.e06f3879055a@nixpkgs.nixlore.dev>
In-Reply-To: <582923@nixpkgs.nixlore.dev>
References: <582923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582923/commits/e06f3879055a3cd2ab9648d6b376528e8c659c2e
X-GitHub-Login: nimakalantar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: pi (deepseek-v4.1-flash)
---
 .../python-modules/hassette-wire/default.nix  | 42 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/development/python-modules/hassette-wire/default.nix

diff --git a/pkgs/development/python-modules/hassette-wire/default.nix b/pkgs/development/python-modules/hassette-wire/default.nix
new file mode 100644
index 000000000000..84fe413b8f4f
--- /dev/null
+++ b/pkgs/development/python-modules/hassette-wire/default.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pydantic,
+  pytest-asyncio,
+  pytestCheckHook,
+  uv-build,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "hassette-wire";
+  version = "0.66.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "NodeJSmith";
+    repo = "hassette";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-mB2KH511pk34I66Lofy8ih7G+JB8Ms/S6m+COtNvm6w=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/wire";
+
+  build-system = [ uv-build ];
+
+  dependencies = [ pydantic ];
+
+  nativeCheckInputs = [
+    pytest-asyncio
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "hassette_wire" ];
+
+  meta = {
+    description = "Wire types shared between hassette and its client";
+    homepage = "https://github.com/NodeJSmith/hassette";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ nimakalantar ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7caa1ac34c19..530a237380c6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7601,6 +7601,8 @@ self: super: with self; {
 
   hass-splunk = callPackage ../development/python-modules/hass-splunk { };
 
+  hassette-wire = callPackage ../development/python-modules/hassette-wire { };
+
   hassil = callPackage ../development/python-modules/hassil { };
 
   hatasm = callPackage ../development/python-modules/hatasm { };
