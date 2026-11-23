From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.rainbowminer-api-client: init at 0.2.3
Date: Mon, 23 Nov 2026 05:59:11 +0000
Message-ID: <591982.patch.ca7c5cd77d03@nixpkgs.nixlore.dev>
In-Reply-To: <591982@nixpkgs.nixlore.dev>
References: <591982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591982/commits/ca7c5cd77d0307da74e938b8416f9657be45954f
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../rainbowminer-api-client/default.nix       | 56 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 58 insertions(+)
 create mode 100644 pkgs/development/python-modules/rainbowminer-api-client/default.nix

diff --git a/pkgs/development/python-modules/rainbowminer-api-client/default.nix b/pkgs/development/python-modules/rainbowminer-api-client/default.nix
new file mode 100644
index 000000000000..3dd0a0515653
--- /dev/null
+++ b/pkgs/development/python-modules/rainbowminer-api-client/default.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pythonOlder,
+  setuptools,
+  setuptools-scm,
+  aiohttp,
+  pydantic,
+  yarl,
+  pytest-aiohttp,
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "rainbowminer-api-client";
+  version = "0.2.3";
+  pyproject = true;
+
+  disabled = pythonOlder "3.14";
+
+  src = fetchFromGitHub {
+    owner = "El1t3Mult1pl3x0r";
+    repo = "rainbowminer-api-client";
+    tag = finalAttrs.version;
+    hash = "sha256-OP9TzxU3RgK2tXnVsaLub7aLWZ5Cp42+/dUvVxm1RmY=";
+  };
+
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  dependencies = [
+    aiohttp
+    pydantic
+    yarl
+  ];
+
+  __darwinAllowLocalNetworking = true;
+
+  nativeCheckInputs = [
+    pytest-aiohttp
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "rainbowminer_api_client" ];
+
+  meta = {
+    description = "Python API client for the RainbowMiner multipool cryptominer";
+    homepage = "https://github.com/El1t3Mult1pl3x0r/rainbowminer-api-client";
+    changelog = "https://github.com/El1t3Mult1pl3x0r/rainbowminer-api-client/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a20e474d2353..16c37f3f2a49 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18134,6 +18134,8 @@ self: super: with self; {
 
   railroad-diagrams = callPackage ../development/python-modules/railroad-diagrams { };
 
+  rainbowminer-api-client = callPackage ../development/python-modules/rainbowminer-api-client { };
+
   raincloudy = callPackage ../development/python-modules/raincloudy { };
 
   ramlfications = callPackage ../development/python-modules/ramlfications { };
