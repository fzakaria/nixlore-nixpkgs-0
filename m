From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.aiocentriconnect: init at 0.2.3
Date: Sun, 07 Jun 2026 02:46:42 +0000
Message-ID: <529002.patch.20affa47694f@nixpkgs.nixlore.dev>
In-Reply-To: <529002@nixpkgs.nixlore.dev>
References: <529002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529002/commits/20affa47694fababfebaa21e63f32f6626ffe301
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../aiocentriconnect/default.nix              | 49 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 51 insertions(+)
 create mode 100644 pkgs/development/python-modules/aiocentriconnect/default.nix

diff --git a/pkgs/development/python-modules/aiocentriconnect/default.nix b/pkgs/development/python-modules/aiocentriconnect/default.nix
new file mode 100644
index 000000000000..d1dcd4c93e2e
--- /dev/null
+++ b/pkgs/development/python-modules/aiocentriconnect/default.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  aiohttp,
+  async-timeout,
+  backoff,
+  aresponses,
+  pytest-asyncio,
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "aiocentriconnect";
+  version = "0.2.3";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "gresrun";
+    repo = "aiocentriconnect";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-CBCD5JMUBD0NpkUVIaCXdsbKYgucELs11Pk9z0YufQw=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    aiohttp
+    async-timeout
+    backoff
+  ];
+
+  nativeCheckInputs = [
+    aresponses
+    pytest-asyncio
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "aiocentriconnect" ];
+
+  meta = {
+    description = "Asynchronous Python client for CentriConnect/MyPropane API";
+    homepage = "https://github.com/gresrun/aiocentriconnect";
+    changelog = "https://github.com/gresrun/aiocentriconnect/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ba293e3e670f..3c42523415fe 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -246,6 +246,8 @@ self: super: with self; {
 
   aiocache = callPackage ../development/python-modules/aiocache { };
 
+  aiocentriconnect = callPackage ../development/python-modules/aiocentriconnect { };
+
   aiocmd = callPackage ../development/python-modules/aiocmd { };
 
   aiocoap = callPackage ../development/python-modules/aiocoap { };
