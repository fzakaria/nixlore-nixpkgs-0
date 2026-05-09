From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tbats: drop
Date: Sat, 09 May 2026 17:23:36 +0000
Message-ID: <518444.patch.a50c2caeacaf@nixpkgs.nixlore.dev>
In-Reply-To: <518444@nixpkgs.nixlore.dev>
References: <518444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518444/commits/a50c2caeacaf400088bd97b86752a50df6776a15
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/tbats/default.nix          | 57 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 59 deletions(-)
 delete mode 100644 pkgs/development/python-modules/tbats/default.nix

diff --git a/pkgs/development/python-modules/tbats/default.nix b/pkgs/development/python-modules/tbats/default.nix
deleted file mode 100644
index b1f71c1a0a66..000000000000
--- a/pkgs/development/python-modules/tbats/default.nix
+++ /dev/null
@@ -1,57 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  setuptools,
-  numpy,
-  pmdarima,
-  scikit-learn,
-  scipy,
-  pytestCheckHook,
-}:
-
-buildPythonPackage rec {
-  pname = "tbats";
-  version = "1.1.3";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "intive-DataScience";
-    repo = "tbats";
-    rev = version;
-    hash = "sha256-f6QqDq/ffbnFBZRAT6KQRlqvZZSE+Pff2/o+htVabZI=";
-  };
-
-  nativeBuildInputs = [ setuptools ];
-
-  propagatedBuildInputs = [
-    numpy
-    pmdarima
-    scikit-learn
-    scipy
-  ];
-
-  nativeCheckInputs = [ pytestCheckHook ];
-
-  enabledTestPaths = [
-    # test_R folder is just for comparison of results with R lib
-    # we need only test folder
-    "test/"
-  ];
-
-  # several tests has same name, so we use --deselect instead of disableTests
-  dilsabledTestPaths = [
-    # Test execution is too long > 15 min
-    "test/tbats/TBATS_test.py::TestTBATS::test_fit_predict_trigonometric_seasonal"
-  ];
-
-  pythonImportsCheck = [ "tbats" ];
-
-  meta = {
-    description = "BATS and TBATS forecasting methods";
-    homepage = "https://github.com/intive-DataScience/tbats";
-    changelog = "https://github.com/intive-DataScience/tbats/releases/tag/${src.rev}";
-    license = lib.licenses.mit;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 56123b35c59b..f95a0cc2fb5e 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -580,6 +580,7 @@ mapAliases {
   systembridge = throw "systembridge has been removed because it is unmaintained upstream"; # Added 2025-11-23
   systemd = throw "systemd was removed because it was misnamed; use systemd-python instead"; # added 2025-11-09
   sysv_ipc = throw "'sysv_ipc' has been renamed to/replaced by 'sysv-ipc'"; # Converted to throw 2025-10-29
+  tbats = throw "'tbats' has been removed due to lack of upstream maintenance"; # Added 2026-05-11
   tbm-utils = throw "'tbm-utils' has been removed as it is unmaintained since 2020"; # Added 2026-03-12
   tensorflow-bin_2 = throw "'tensorflow-bin_2' has been renamed to/replaced by 'tensorflow-bin'"; # Converted to throw 2025-10-29
   tensorflow-build_2 = throw "'tensorflow-build_2' has been renamed to/replaced by 'tensorflow-build'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 87bf5404cb22..094a9f65f8a8 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -19135,8 +19135,6 @@ self: super: with self; {
 
   taxii2-client = callPackage ../development/python-modules/taxii2-client { };
 
-  tbats = callPackage ../development/python-modules/tbats { };
-
   tblib = callPackage ../development/python-modules/tblib { };
 
   tblite = callPackage ../development/libraries/science/chemistry/tblite/python.nix {
