From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python3Packages.openccu-loom-client: init at 2026.7.4
Date: Thu, 09 Jul 2026 02:18:28 +0000
Message-ID: <539795.patch.bc0806ab521b@nixpkgs.nixlore.dev>
In-Reply-To: <539795@nixpkgs.nixlore.dev>
References: <539795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539795/commits/bc0806ab521b7e0c640316cc7d5a8697424fe935
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../openccu-loom-client/default.nix           | 52 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 54 insertions(+)
 create mode 100644 pkgs/development/python-modules/openccu-loom-client/default.nix

diff --git a/pkgs/development/python-modules/openccu-loom-client/default.nix b/pkgs/development/python-modules/openccu-loom-client/default.nix
new file mode 100644
index 000000000000..f9b4e4c31f03
--- /dev/null
+++ b/pkgs/development/python-modules/openccu-loom-client/default.nix
@@ -0,0 +1,52 @@
+{
+  aiohomematic,
+  aiohttp,
+  buildPythonPackage,
+  fetchFromGitHub,
+  lib,
+  openccu-loom-types,
+  pydantic,
+  pytest-asyncio,
+  pytestCheckHook,
+  python-slugify,
+  setuptools,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "openccu-loom-client";
+  version = "2026.7.4";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "SukramJ";
+    repo = "openccu-loom-client";
+    tag = finalAttrs.version;
+    hash = "sha256-eI8fDslP4yVNamJtYTaMG7yw0liPAib0WmCUu+E9WUk=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    aiohomematic
+    aiohttp
+    openccu-loom-types
+    pydantic
+    python-slugify
+  ];
+
+  pythonImportsCheck = [ "openccu_loom_client" ];
+
+  nativeCheckInputs = [
+    pytest-asyncio
+    pytestCheckHook
+  ];
+
+  meta = {
+    changelog = "https://github.com/SukramJ/openccu-loom-client/blob/${finalAttrs.src.tag}/changelog.md";
+    description = "Async Python REST + WebSocket client for the openccu-loom daemon";
+    homepage = "https://github.com/SukramJ/openccu-loom-client";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.dotlambda ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c60d32a31471..3d74d96ced12 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12163,6 +12163,8 @@ self: super: with self; {
 
   openccu-data = callPackage ../development/python-modules/openccu-data { };
 
+  openccu-loom-client = callPackage ../development/python-modules/openccu-loom-client { };
+
   openccu-loom-types = callPackage ../development/python-modules/openccu-loom-types { };
 
   opencensus = callPackage ../development/python-modules/opencensus { };
