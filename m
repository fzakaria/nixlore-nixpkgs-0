From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.aioengiebelgium: init at 0.8.2
Date: Tue, 17 Nov 2026 04:01:49 +0000
Message-ID: <589306.patch.1e1d72846fd5@nixpkgs.nixlore.dev>
In-Reply-To: <589306@nixpkgs.nixlore.dev>
References: <589306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589306/commits/1e1d72846fd5e7bb1489e7553a0d815282852db0
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../aioengiebelgium/default.nix               | 50 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 52 insertions(+)
 create mode 100644 pkgs/development/python-modules/aioengiebelgium/default.nix

diff --git a/pkgs/development/python-modules/aioengiebelgium/default.nix b/pkgs/development/python-modules/aioengiebelgium/default.nix
new file mode 100644
index 000000000000..68f62e3b23c2
--- /dev/null
+++ b/pkgs/development/python-modules/aioengiebelgium/default.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pythonOlder,
+  uv-build,
+  aiohttp,
+  aioresponses,
+  pytest-asyncio,
+  pytestCheckHook,
+  pyyaml,
+  syrupy,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "aioengiebelgium";
+  version = "0.8.2";
+  pyproject = true;
+
+  disabled = pythonOlder "3.14";
+
+  src = fetchFromGitHub {
+    owner = "DaanVervacke";
+    repo = "aioengiebelgium";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-TfecqqRA+2nTMj+8wqSOMznHdFe0ZdVwTM3j557uHB8=";
+  };
+
+  build-system = [ uv-build ];
+
+  dependencies = [ aiohttp ];
+
+  nativeCheckInputs = [
+    aioresponses
+    pytest-asyncio
+    pytestCheckHook
+    pyyaml
+    syrupy
+  ];
+
+  pythonImportsCheck = [ "aioengiebelgium" ];
+
+  meta = {
+    description = "Unofficial asynchronous Python library to interact with the ENGIE Belgium API";
+    homepage = "https://github.com/DaanVervacke/aioengiebelgium";
+    changelog = "https://github.com/DaanVervacke/aioengiebelgium/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 412dfadddcca..030887d410fd 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -306,6 +306,8 @@ self: super: with self; {
 
   aioemonitor = callPackage ../development/python-modules/aioemonitor { };
 
+  aioengiebelgium = callPackage ../development/python-modules/aioengiebelgium { };
+
   aioesphomeapi = callPackage ../development/python-modules/aioesphomeapi { };
 
   aioextensions = callPackage ../development/python-modules/aioextensions { };
