From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.solyx-energy-api-client: init at 0.2.0
Date: Mon, 23 Nov 2026 21:40:58 +0000
Message-ID: <592283.patch.77c5d7331e7b@nixpkgs.nixlore.dev>
In-Reply-To: <592283@nixpkgs.nixlore.dev>
References: <592283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592283/commits/77c5d7331e7bd475ea95c9697fbc0a1827ba6291
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../solyx-energy-api-client/default.nix       | 47 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 49 insertions(+)
 create mode 100644 pkgs/development/python-modules/solyx-energy-api-client/default.nix

diff --git a/pkgs/development/python-modules/solyx-energy-api-client/default.nix b/pkgs/development/python-modules/solyx-energy-api-client/default.nix
new file mode 100644
index 000000000000..22adcb3c3500
--- /dev/null
+++ b/pkgs/development/python-modules/solyx-energy-api-client/default.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  aiohttp,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pytest-asyncio,
+  pytestCheckHook,
+  pythonOlder,
+  setuptools,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "solyx-energy-api-client";
+  version = "0.2.0";
+  pyproject = true;
+
+  disabled = pythonOlder "3.14";
+
+  src = fetchFromGitHub {
+    owner = "openremote";
+    repo = "solyx-homeassistant-integration";
+    rev = "ea4377b67e6c953a0c01a978579fe857a8f60c0b";
+    hash = "sha256-/PqhZNInow8vEbwcAJP3UOwqsIbwjjKetbOivh2mFeg=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/libraries/api";
+
+  build-system = [ setuptools ];
+
+  dependencies = [ aiohttp ];
+
+  nativeCheckInputs = [
+    pytest-asyncio
+    pytestCheckHook
+  ];
+
+  enabledTestPaths = [ "../../tests/api" ];
+
+  pythonImportsCheck = [ "solyx_energy_api" ];
+
+  meta = {
+    description = "Async API client for Solyx Energy devices";
+    homepage = "https://github.com/openremote/solyx-homeassistant-integration";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0e6afa846804..3d58810024f1 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -19803,6 +19803,8 @@ self: super: with self; {
 
   solo-python = callPackage ../development/python-modules/solo-python { };
 
+  solyx-energy-api-client = callPackage ../development/python-modules/solyx-energy-api-client { };
+
   somajo = callPackage ../development/python-modules/somajo { };
 
   somfy-mylink-synergy = callPackage ../development/python-modules/somfy-mylink-synergy { };
