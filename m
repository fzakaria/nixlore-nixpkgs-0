From: "DESPsyched" <priyanshu.tripathi@deshaw.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pydantic-yaml: init at 1.8.0
Date: Mon, 22 Jun 2026 11:43:57 +0000
Message-ID: <534224.patch.dadc0eb89d5d@nixpkgs.nixlore.dev>
In-Reply-To: <534224@nixpkgs.nixlore.dev>
References: <534224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534224/commits/dadc0eb89d5d7d21fcfac16db18fb39394297a11
X-GitHub-Login: DESPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Re-init after it was removed in #443998
---
 .../python-modules/pydantic-yaml/default.nix  | 60 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 62 insertions(+)
 create mode 100644 pkgs/development/python-modules/pydantic-yaml/default.nix

diff --git a/pkgs/development/python-modules/pydantic-yaml/default.nix b/pkgs/development/python-modules/pydantic-yaml/default.nix
new file mode 100644
index 000000000000..644eaa1bfd0f
--- /dev/null
+++ b/pkgs/development/python-modules/pydantic-yaml/default.nix
@@ -0,0 +1,60 @@
+{
+  buildPythonPackage,
+  fetchFromGitHub,
+  lib,
+
+  # build system
+  hatchling,
+  hatch-vcs,
+
+  # dependencies
+  pydantic,
+  ruamel-yaml,
+  typing-extensions,
+
+  # test dependencies
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "pydantic-yaml";
+  version = "1.8.0";
+  pyproject = true;
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "NowanIlfideme";
+    repo = "pydantic-yaml";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-H4qRYfAGDUhD0pHb+Z5Pi13sXyxv6x+JnW7zPNYHW4s=";
+  };
+
+  build-system = [
+    hatchling
+    hatch-vcs
+  ];
+
+  dependencies = [
+    pydantic
+    ruamel-yaml
+    typing-extensions
+  ];
+
+  pythonImportsCheck = [ "pydantic_yaml" ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  meta = {
+    changelog = "https://github.com/pydantic/pydantic-core/releases/tag/${finalAttrs.src.tag}";
+    description = "YAML reading/writing for Pydantic models";
+    homepage = "https://github.com/NowanIlfideme/pydantic-yaml";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      de11n
+      despsyched
+    ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6c08a84cbf5c..dfca80b00d6c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13920,6 +13920,8 @@ self: super: with self; {
 
   pydantic-settings = callPackage ../development/python-modules/pydantic-settings { };
 
+  pydantic-yaml = callPackage ../development/python-modules/pydantic-yaml { };
+
   pydantic-zarr = callPackage ../development/python-modules/pydantic-zarr { };
 
   pydantic_1 = callPackage ../development/python-modules/pydantic/1.nix { };
