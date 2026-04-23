From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] python314Packages.lifx-async: init at 5.4.8
Date: Thu, 23 Apr 2026 01:19:01 +0000
Message-ID: <512613.patch.c69a27c1ff56@nixpkgs.nixlore.dev>
In-Reply-To: <512613@nixpkgs.nixlore.dev>
References: <512613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512613/commits/c69a27c1ff566c10fec70c2bdeca37a2d7deec1c
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/lifx-async/default.nix     | 51 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 53 insertions(+)
 create mode 100644 pkgs/development/python-modules/lifx-async/default.nix

diff --git a/pkgs/development/python-modules/lifx-async/default.nix b/pkgs/development/python-modules/lifx-async/default.nix
new file mode 100644
index 000000000000..7a0d8cef2351
--- /dev/null
+++ b/pkgs/development/python-modules/lifx-async/default.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  lifx-emulator-core,
+  pytest-asyncio,
+  pytest-benchmark,
+  pytest-cov-stub,
+  pytest-retry,
+  pytest-timeout,
+  pytest-xdist,
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "lifx-async";
+  version = "5.4.8";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "Djelibeybi";
+    repo = "lifx-async";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-392gHHekZ+rfZzR21ISUqdFiLGFoQSkJeyn3oRSs3+g=";
+  };
+
+  build-system = [ hatchling ];
+
+  __darwinAllowLocalNetworking = true;
+
+  nativeCheckInputs = [
+    lifx-emulator-core
+    pytest-asyncio
+    pytest-benchmark
+    pytest-cov-stub
+    pytest-retry
+    pytest-timeout
+    pytest-xdist
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "lifx" ];
+
+  meta = {
+    description = "Modern, type-safe, async Python library for controlling LIFX lights";
+    homepage = "https://github.com/Djelibeybi/lifx-async/";
+    license = lib.licenses.upl;
+    maintainers = with lib.maintainers; [ SuperSandro2000 ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 8292f6470614..1ade3f90f94e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8985,6 +8985,8 @@ self: super: with self; {
 
   lifelines = callPackage ../development/python-modules/lifelines { };
 
+  lifx-async = callPackage ../development/python-modules/lifx-async { };
+
   lifx-emulator-core = callPackage ../development/python-modules/lifx-emulator-core { };
 
   lightgbm = callPackage ../development/python-modules/lightgbm { };
