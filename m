From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 020/100] python3Packages.fronius-solarapi: init at 0.1.1
Date: Mon, 16 Nov 2026 14:53:19 +0000
Message-ID: <589054.patch.467818b79a3c@nixpkgs.nixlore.dev>
In-Reply-To: <589054@nixpkgs.nixlore.dev>
References: <589054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589054/commits/467818b79a3c05525f4a50d60b5167442329c06e
X-GitHub-Login: isomarcte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../fronius-solarapi/default.nix              | 49 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 51 insertions(+)
 create mode 100644 pkgs/development/python-modules/fronius-solarapi/default.nix

diff --git a/pkgs/development/python-modules/fronius-solarapi/default.nix b/pkgs/development/python-modules/fronius-solarapi/default.nix
new file mode 100644
index 000000000000..0a93ffa62f19
--- /dev/null
+++ b/pkgs/development/python-modules/fronius-solarapi/default.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  aiohttp,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatch-vcs,
+  hatchling,
+  pytest-asyncio,
+  pytestCheckHook,
+  syrupy,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "fronius-solarapi";
+  version = "0.1.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "farmio";
+    repo = "fronius-solarapi";
+    tag = finalAttrs.version;
+    hash = "sha256-6j0DdKyfMF2utS6JMG8t3VyezYSFtA9HEy4qZmwGlCA=";
+  };
+
+  build-system = [
+    hatch-vcs
+    hatchling
+  ];
+
+  dependencies = [
+    aiohttp
+  ];
+
+  nativeCheckInputs = [
+    pytest-asyncio
+    pytestCheckHook
+    syrupy
+  ];
+
+  pythonImportsCheck = [ "fronius_solarapi" ];
+
+  meta = {
+    description = "Async Python library for the Fronius Solar API (v0 and v1), built on aiohttp";
+    homepage = "https://github.com/farmio/fronius-solarapi";
+    changelog = "https://github.com/farmio/fronius-solarapi/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.gpl3Plus;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 412dfadddcca..57996564d71a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6650,6 +6650,8 @@ self: super: with self; {
 
   fronius-modbus = callPackage ../development/python-modules/fronius-modbus { };
 
+  fronius-solarapi = callPackage ../development/python-modules/fronius-solarapi { };
+
   frozendict = callPackage ../development/python-modules/frozendict { };
 
   frozenlist = callPackage ../development/python-modules/frozenlist { };
