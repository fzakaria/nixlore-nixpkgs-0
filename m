From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.aiohomematic-config: init at 2026.2.10
Date: Tue, 24 Feb 2026 21:10:22 +0000
Message-ID: <493788.patch.6c9fd42a693e@nixpkgs.nixlore.dev>
In-Reply-To: <493788@nixpkgs.nixlore.dev>
References: <493788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493788/commits/6c9fd42a693e9921be63ea13ef93e66e2018aefa
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../aiohomematic-config/default.nix           | 45 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/development/python-modules/aiohomematic-config/default.nix

diff --git a/pkgs/development/python-modules/aiohomematic-config/default.nix b/pkgs/development/python-modules/aiohomematic-config/default.nix
new file mode 100644
index 000000000000..a5da572ad6cb
--- /dev/null
+++ b/pkgs/development/python-modules/aiohomematic-config/default.nix
@@ -0,0 +1,45 @@
+{
+  aiohomematic,
+  buildPythonPackage,
+  fetchFromGitHub,
+  lib,
+  pydantic,
+  pytest-asyncio,
+  pytestCheckHook,
+  setuptools,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "aiohomematic-config";
+  version = "2026.2.10";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "sukramj";
+    repo = "aiohomematic-config";
+    tag = finalAttrs.version;
+    hash = "sha256-gb6cxo2gTQU95G76YE46/U1O0Tmj1CRq0+lMLkDQzfg=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    aiohomematic
+    pydantic
+  ];
+
+  pythonImportsCheck = [ "aiohomematic_config" ];
+
+  nativeCheckInputs = [
+    pytest-asyncio
+    pytestCheckHook
+  ];
+
+  meta = {
+    changelog = "https://github.com/sukramj/aiohomematic-config/blob/${finalAttrs.src.tag}/changelog.md";
+    description = "Presentation-layer library for Homematic device configuration UI";
+    homepage = "https://github.com/sukramj/aiohomematic-config";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.dotlambda ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 97cd9f6d1339..31feb1cce984 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -310,6 +310,8 @@ self: super: with self; {
 
   aiohomematic = callPackage ../development/python-modules/aiohomematic { };
 
+  aiohomematic-config = callPackage ../development/python-modules/aiohomematic-config { };
+
   aiohomematic-test-support = callPackage ../development/python-modules/aiohomematic-test-support { };
 
   aiohttp = callPackage ../development/python-modules/aiohttp { };
