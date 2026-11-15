From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.aioabrp: init at 0.9.0
Date: Sun, 15 Nov 2026 22:23:39 +0000
Message-ID: <588779.patch.a6849537b128@nixpkgs.nixlore.dev>
In-Reply-To: <588779@nixpkgs.nixlore.dev>
References: <588779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588779/commits/a6849537b128c48b6617abda1ebf557c99125b90
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/aioabrp/default.nix        | 54 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 56 insertions(+)
 create mode 100644 pkgs/development/python-modules/aioabrp/default.nix

diff --git a/pkgs/development/python-modules/aioabrp/default.nix b/pkgs/development/python-modules/aioabrp/default.nix
new file mode 100644
index 000000000000..68453d4279eb
--- /dev/null
+++ b/pkgs/development/python-modules/aioabrp/default.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  aiohttp,
+  aioresponses,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatch-vcs,
+  hatchling,
+  packaging,
+  pytest-asyncio,
+  pytestCheckHook,
+  pythonOlder,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "aioabrp";
+  version = "0.9.0";
+  pyproject = true;
+
+  disabled = pythonOlder "3.14";
+
+  src = fetchFromGitHub {
+    owner = "mtandersson";
+    repo = "aioabrp";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-VeuatqfbYHX6TPdYNI5mA7Mi/2kyUyE8+jPXsaFbRQQ=";
+  };
+
+  build-system = [
+    hatch-vcs
+    hatchling
+  ];
+
+  dependencies = [ aiohttp ];
+
+  nativeCheckInputs = [
+    aioresponses
+    packaging
+    pytest-asyncio
+    pytestCheckHook
+  ];
+
+  __darwinAllowLocalNetworking = true;
+
+  pythonImportsCheck = [ "aioabrp" ];
+
+  meta = {
+    description = "Async Python client for the A Better Routeplanner (ABRP) / Iternio telemetry API";
+    homepage = "https://github.com/mtandersson/aioabrp";
+    changelog = "https://github.com/mtandersson/aioabrp/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 21c8eb89cc46..cd24d128381e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -208,6 +208,8 @@ self: super: with self; {
 
   aio-wattwaechter = callPackage ../development/python-modules/aio-wattwaechter { };
 
+  aioabrp = callPackage ../development/python-modules/aioabrp { };
+
   aioacaia = callPackage ../development/python-modules/aioacaia { };
 
   aioairctrl = callPackage ../development/python-modules/aioairctrl { };
