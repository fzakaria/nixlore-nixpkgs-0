From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.prime-pydantic-config: init at 0.4.3
Date: Sun, 15 Nov 2026 21:40:55 +0000
Message-ID: <588766.patch.1839ee080fa9@nixpkgs.nixlore.dev>
In-Reply-To: <588766@nixpkgs.nixlore.dev>
References: <588766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588766/commits/1839ee080fa9f68bfd44429bae9014117165dc2a
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../prime-pydantic-config/default.nix         | 63 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 65 insertions(+)
 create mode 100644 pkgs/development/python-modules/prime-pydantic-config/default.nix

diff --git a/pkgs/development/python-modules/prime-pydantic-config/default.nix b/pkgs/development/python-modules/prime-pydantic-config/default.nix
new file mode 100644
index 000000000000..ecd3ee54562a
--- /dev/null
+++ b/pkgs/development/python-modules/prime-pydantic-config/default.nix
@@ -0,0 +1,63 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  hatch-vcs,
+  hatchling,
+
+  # dependencies
+  pydantic,
+
+  # optional-dependencies
+  pyyaml,
+  tomli,
+
+  # tests
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "prime-pydantic-config";
+  version = "0.4.3";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "PrimeIntellect-ai";
+    repo = "pydantic-config";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Uj103l/dk+4Duc6QDm/mS8Pnv2wHvMtfYTqgMEWxbw8=";
+  };
+
+  env.SETUPTOOLS_SCM_PRETEND_VERSION = finalAttrs.version;
+
+  build-system = [
+    hatch-vcs
+    hatchling
+  ];
+
+  dependencies = [
+    pydantic
+  ];
+
+  optional-dependencies = {
+    yaml = [ pyyaml ];
+    toml = [ tomli ];
+  };
+
+  pythonImportsCheck = [ "pydantic_config" ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ]
+  ++ lib.concatAttrValues finalAttrs.passthru.optional-dependencies;
+
+  meta = {
+    description = "Pydantic-driven CLI with TOML/YAML config file support for ML";
+    homepage = "https://github.com/PrimeIntellect-ai/pydantic-config";
+    changelog = "https://github.com/PrimeIntellect-ai/pydantic-config/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ GaetanLepage ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index cf76aa3e0f89..9adad36a9a0b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14198,6 +14198,8 @@ self: super: with self; {
 
   pricehist = callPackage ../development/python-modules/pricehist { };
 
+  prime-pydantic-config = callPackage ../development/python-modules/prime-pydantic-config { };
+
   primecountpy = callPackage ../development/python-modules/primecountpy { };
 
   primepy = callPackage ../development/python-modules/primepy { };
