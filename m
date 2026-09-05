From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.aiohortos: init at 0.3.1
Date: Sat, 05 Sep 2026 02:07:59 +0000
Message-ID: <560082.patch.e336aa93125c@nixpkgs.nixlore.dev>
In-Reply-To: <560082@nixpkgs.nixlore.dev>
References: <560082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560082/commits/e336aa93125c7e51c0a4502dbe282509d1dd654c
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/aiohortos/default.nix      | 52 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 54 insertions(+)
 create mode 100644 pkgs/development/python-modules/aiohortos/default.nix

diff --git a/pkgs/development/python-modules/aiohortos/default.nix b/pkgs/development/python-modules/aiohortos/default.nix
new file mode 100644
index 000000000000..1c7d7a228cab
--- /dev/null
+++ b/pkgs/development/python-modules/aiohortos/default.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  aiohttp,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  pytest-asyncio,
+  pytest-cov-stub,
+  pytestCheckHook,
+  pythonOlder,
+  yarl,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "aiohortos";
+  version = "0.3.1";
+  pyproject = true;
+
+  disabled = pythonOlder "3.13";
+
+  src = fetchFromGitHub {
+    owner = "wildekek";
+    repo = "aiohortos";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-8CBD9hncGHitGOThZATxsH7Z45EQ6taGFPq4cRwcK/8=";
+  };
+
+  build-system = [ hatchling ];
+
+  dependencies = [
+    aiohttp
+    yarl
+  ];
+
+  nativeCheckInputs = [
+    pytest-asyncio
+    pytest-cov-stub
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "aiohortos" ];
+
+  __darwinAllowLocalNetworking = true;
+
+  meta = {
+    description = "Async client for the Ridder HortOS Automation API";
+    homepage = "https://github.com/wildekek/aiohortos";
+    changelog = "https://github.com/wildekek/aiohortos/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 29960a47fe05..87b35a8dfb88 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -334,6 +334,8 @@ self: super: with self; {
 
   aiohomematic-test-support = callPackage ../development/python-modules/aiohomematic-test-support { };
 
+  aiohortos = callPackage ../development/python-modules/aiohortos { };
+
   aiohttp = callPackage ../development/python-modules/aiohttp { };
 
   aiohttp-apispec = callPackage ../development/python-modules/aiohttp-apispec { };
