From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/64] python3Packages.actron-neo-api: init at 0.1.84
Date: Fri, 31 Oct 2025 22:50:05 +0000
Message-ID: <457380.patch.ae69e30d0b1b@nixpkgs.nixlore.dev>
In-Reply-To: <457380@nixpkgs.nixlore.dev>
References: <457380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457380/commits/ae69e30d0b1bc93b321932fb3d0ebfaf358ef65e
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/actron-neo-api/default.nix | 58 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 60 insertions(+)
 create mode 100644 pkgs/development/python-modules/actron-neo-api/default.nix

diff --git a/pkgs/development/python-modules/actron-neo-api/default.nix b/pkgs/development/python-modules/actron-neo-api/default.nix
new file mode 100644
index 000000000000..bd64ad0e9547
--- /dev/null
+++ b/pkgs/development/python-modules/actron-neo-api/default.nix
@@ -0,0 +1,58 @@
+{
+  aiohttp,
+  buildPythonPackage,
+  fetchFromGitHub,
+  lib,
+  pydantic,
+  pytest-asyncio,
+  pytestCheckHook,
+  setuptools,
+  setuptools-scm,
+}:
+
+buildPythonPackage rec {
+  pname = "actron-neo-api";
+  version = "0.1.84";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "kclif9";
+    repo = "actronneoapi";
+    tag = "v${version}";
+    hash = "sha256-ihIg264ZX0tCfRwVLkiq62ke2G125ObcrVabPCDrc4c=";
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
+  ];
+
+  pythonImportsCheck = [ "actron_neo_api" ];
+
+  nativeCheckInputs = [
+    pytest-asyncio
+    pytestCheckHook
+  ];
+
+  disabledTests = [
+    # test hangs
+    "test_poll_for_token_pending"
+    # AttributeError: property 'authorization_header' of 'ActronAirOAuth2DeviceCodeAuth' object has no setter
+    "test_lazy_token_refres"
+    # ActronAirAuthError: Refresh token is required to refresh the access token
+    "test_get_user_info"
+  ];
+
+  meta = {
+    changelog = "https://github.com/kclif9/actronneoapi/releases/tag/${src.tag}";
+    description = "Communicate with Actron Air systems via the Actron Neo API";
+    homepage = "https://github.com/kclif9/actronneoapi";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.dotlambda ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f22805eed7cc..b672c25ca6b2 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -59,6 +59,8 @@ self: super: with self; {
 
   actdiag = callPackage ../development/python-modules/actdiag { };
 
+  actron-neo-api = callPackage ../development/python-modules/actron-neo-api { };
+
   acunetix = callPackage ../development/python-modules/acunetix { };
 
   adafruit-board-toolkit = callPackage ../development/python-modules/adafruit-board-toolkit { };
