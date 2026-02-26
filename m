From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.uhooapi: init at 1.2.6
Date: Thu, 26 Feb 2026 21:09:41 +0000
Message-ID: <494485.patch.403187877c9a@nixpkgs.nixlore.dev>
In-Reply-To: <494485@nixpkgs.nixlore.dev>
References: <494485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494485/commits/403187877c9a4c086281c794348155d53e0157d7
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/uhooapi/default.nix        | 45 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/development/python-modules/uhooapi/default.nix

diff --git a/pkgs/development/python-modules/uhooapi/default.nix b/pkgs/development/python-modules/uhooapi/default.nix
new file mode 100644
index 000000000000..edb18bd3354c
--- /dev/null
+++ b/pkgs/development/python-modules/uhooapi/default.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  aiohttp,
+  pytestCheckHook,
+  pytest-asyncio,
+  pytest-cov-stub,
+  aioresponses,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "uhooapi";
+  version = "1.2.6";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "getuhoo";
+    repo = "uhooapi";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-DEb54ZoYe9CaxpCoQVpqbQlaZkDLuqRAjiu8SqiI6b0=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [ aiohttp ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-asyncio
+    pytest-cov-stub
+    aioresponses
+  ];
+
+  pythonImportsCheck = [ "uhooapi" ];
+
+  meta = {
+    description = "Python client for uHoo APIs";
+    homepage = "https://github.com/getuhoo/uhooapi";
+    changelog = "https://github.com/getuhoo/uhooapi/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 21b64b48e01d..09339abd078f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -20201,6 +20201,8 @@ self: super: with self; {
 
   uhi = callPackage ../development/python-modules/uhi { };
 
+  uhooapi = callPackage ../development/python-modules/uhooapi { };
+
   uiprotect = callPackage ../development/python-modules/uiprotect { };
 
   ujson = callPackage ../development/python-modules/ujson { };
