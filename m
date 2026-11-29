From: "kilyanni" <github@nkilian.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.fmd-api: init at 3.2.2
Date: Sun, 29 Nov 2026 05:55:15 +0000
Message-ID: <594902.patch.8477e3445300@nixpkgs.nixlore.dev>
In-Reply-To: <594902@nixpkgs.nixlore.dev>
References: <594902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594902/commits/8477e344530013e5989a8453b5643a08c09d720b
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/fmd-api/default.nix        | 51 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 53 insertions(+)
 create mode 100644 pkgs/development/python-modules/fmd-api/default.nix

diff --git a/pkgs/development/python-modules/fmd-api/default.nix b/pkgs/development/python-modules/fmd-api/default.nix
new file mode 100644
index 000000000000..f624c77317db
--- /dev/null
+++ b/pkgs/development/python-modules/fmd-api/default.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  aiohttp,
+  argon2-cffi,
+  cryptography,
+  aioresponses,
+  pytest-asyncio,
+  pytestCheckHook,
+}:
+buildPythonPackage (finalAttrs: {
+  pname = "fmd-api";
+  version = "3.2.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "devinslick";
+    repo = "fmd_api";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-4/LfaF/j03wS5ihFgngg6veToI9q4xSskN15vDFmT1Q=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    aiohttp
+    argon2-cffi
+    cryptography
+  ];
+
+  nativeCheckInputs = [
+    aioresponses
+    pytest-asyncio
+    pytestCheckHook
+  ];
+
+  # These need a full FMD server to run against
+  disabledTestPaths = [ "tests/functional" ];
+
+  pythonImportsCheck = [ "fmd_api" ];
+
+  meta = {
+    description = "Python client for the FMD (Find My Device) server API";
+    homepage = "https://github.com/devinslick/fmd_api";
+    changelog = "https://github.com/devinslick/fmd_api/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.kilyanni ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6b8138eef604..f6a6bc77deb2 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6553,6 +6553,8 @@ self: super: with self; {
 
   flynt = callPackage ../development/python-modules/flynt { };
 
+  fmd-api = callPackage ../development/python-modules/fmd-api { };
+
   fmpy = callPackage ../development/python-modules/fmpy { };
 
   fnllm = callPackage ../development/python-modules/fnllm { };
