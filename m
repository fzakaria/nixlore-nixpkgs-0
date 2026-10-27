From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.systembridgemodels: drop
Date: Tue, 27 Oct 2026 23:39:49 +0000
Message-ID: <579851.patch.474d57d44d7d@nixpkgs.nixlore.dev>
In-Reply-To: <579851@nixpkgs.nixlore.dev>
References: <579851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579851/commits/474d57d44d7d09d60efbf1a8e3b3292163e3489b
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../systembridgemodels/default.nix            | 56 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 58 deletions(-)
 delete mode 100644 pkgs/development/python-modules/systembridgemodels/default.nix

diff --git a/pkgs/development/python-modules/systembridgemodels/default.nix b/pkgs/development/python-modules/systembridgemodels/default.nix
deleted file mode 100644
index 7fa554006934..000000000000
--- a/pkgs/development/python-modules/systembridgemodels/default.nix
+++ /dev/null
@@ -1,56 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  setuptools,
-  pytestCheckHook,
-  syrupy_5,
-}:
-
-buildPythonPackage rec {
-  pname = "systembridgemodels";
-  version = "5.1.1";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "timmo001";
-    repo = "system-bridge-models";
-    tag = version;
-    hash = "sha256-Yh16la+3zk+igdMyHov4rf2M1yAT3JYYe/0IYu/SmVY=";
-  };
-
-  postPatch = ''
-    substituteInPlace setup.py \
-      --replace-fail ".dev0" ""
-  '';
-
-  build-system = [ setuptools ];
-
-  pythonImportsCheck = [ "systembridgemodels" ];
-
-  nativeCheckInputs = [
-    pytestCheckHook
-    syrupy_5
-  ];
-
-  disabledTests = [
-    "test_system"
-    "test_update"
-  ];
-
-  disabledTestPaths = [
-    # https://github.com/timmo001/system-bridge-models/commit/9523179e73b6a13b9987fa861d77bfeeb88203a7
-    "tests/test_update.py"
-    "tests/test_version.py"
-  ];
-
-  pytestFlags = [ "--snapshot-warn-unused" ];
-
-  meta = {
-    changelog = "https://github.com/timmo001/system-bridge-models/releases/tag/${version}";
-    description = "This is the models package used by the System Bridge project";
-    homepage = "https://github.com/timmo001/system-bridge-models";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ dotlambda ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 6f95a3eb1cd4..3e6a6e37b8b3 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -767,6 +767,7 @@ mapAliases {
   synologydsm-api = throw "'synologydsm-api' has been renamed to/replaced by 'py-synologydsm-api'"; # Converted to throw 2025-10-29
   syrupy_6 = syrupy; # added 2026-10-16
   systembridge = throw "systembridge has been removed because it is unmaintained upstream"; # Added 2025-11-23
+  systembridgemodels = throw "'systembridgemodels' has been removed because 'systembridgeconnector' no longer depends on it"; # added 2026-10-27
   systemd = throw "systemd was removed because it was misnamed; use systemd-python instead"; # added 2025-11-09
   sysv_ipc = throw "'sysv_ipc' has been renamed to/replaced by 'sysv-ipc'"; # Converted to throw 2025-10-29
   tago = throw "'tago' has been removed because it was deprecated for tagoio-sdk"; # Added 2026-08-06
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index dccbfc02f446..43d7ebd86b13 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -20527,8 +20527,6 @@ self: super: with self; {
 
   systembridgeconnector = callPackage ../development/python-modules/systembridgeconnector { };
 
-  systembridgemodels = callPackage ../development/python-modules/systembridgemodels { };
-
   systemd-python = callPackage ../development/python-modules/systemd-python {
     inherit (pkgs) systemd;
   };
