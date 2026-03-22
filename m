From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.datashape: drop
Date: Sun, 22 Mar 2026 21:56:45 +0000
Message-ID: <502317.patch.8d9b79f1505b@nixpkgs.nixlore.dev>
In-Reply-To: <502317@nixpkgs.nixlore.dev>
References: <502317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502317/commits/8d9b79f1505b2a8279503b10cff257f685434ed8
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

datashape's last release was in December 2016 [1], upstream has seen no
activity since April 2019 [2], and the package is broken with
Python 3.14 [3].

[1] https://github.com/blaze/datashape/tags
[2] https://github.com/blaze/datashape
[3] https://hydra.nixos.org/build/324627418/nixlog/1
---
 .../python-modules/datashape/default.nix      | 69 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 71 deletions(-)
 delete mode 100644 pkgs/development/python-modules/datashape/default.nix

diff --git a/pkgs/development/python-modules/datashape/default.nix b/pkgs/development/python-modules/datashape/default.nix
deleted file mode 100644
index 176a3136a802..000000000000
--- a/pkgs/development/python-modules/datashape/default.nix
+++ /dev/null
@@ -1,69 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-
-  # build-system
-  setuptools,
-  versioneer,
-
-  # dependencies
-  multipledispatch,
-  numpy,
-  python-dateutil,
-
-  # tests
-  pytestCheckHook,
-}:
-
-buildPythonPackage rec {
-  pname = "datashape";
-  version = "0.5.4";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "blaze";
-    repo = "datashape";
-    tag = version;
-    hash = "sha256-jkGdzDSh2JHQ/Fvft/QPmpmWUSiFWT5OLX0HKaeQFGY=";
-  };
-
-  postPatch = ''
-    # Remove vendorized versioneer.py
-    rm versioneer.py
-  '';
-
-  build-system = [
-    setuptools
-    versioneer
-  ];
-
-  dependencies = [
-    multipledispatch
-    numpy
-    python-dateutil
-  ];
-
-  nativeCheckInputs = [
-    pytestCheckHook
-  ];
-
-  disabledTests = [
-    # AttributeError: `np.unicode_` was removed in the NumPy 2.0 release. Use `np.str_` instead.
-    "test_from_numpy_dtype_fails"
-    "test_string_from_CType_classmethod"
-  ];
-
-  disabledTestPaths = [
-    # numpy incompatibilities
-    # https://github.com/blaze/datashape/issues/232
-    "datashape/tests/test_str.py"
-    "datashape/tests/test_user.py"
-  ];
-  meta = {
-    description = "Data description language";
-    homepage = "https://github.com/ContinuumIO/datashape";
-    changelog = "https://github.com/blaze/datashape/releases/tag/${version}";
-    license = lib.licenses.bsd2;
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 9d6d8c94d790..0e0f3767e221 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -136,6 +136,7 @@ mapAliases {
   cx_Freeze = throw "'cx_Freeze' has been renamed to/replaced by 'cx-freeze'"; # Converted to throw 2025-10-29
   cx_oracle = throw "'cx_oracle' has been renamed to/replaced by 'cx-oracle'"; # Converted to throw 2025-10-29
   dalle-mini = throw "'dalle-mini' has been removed due to lack of upstream maintenance"; # added 2026-02-26
+  datashape = throw "'datashape' has been removed as it was unmaintained upstream"; # Added 2026-03-22
   datatable = throw "'datatable' has been removed due to lack of upstream maintenance"; # added 2026-02-02
   dateutil = throw "'dateutil' has been renamed to/replaced by 'python-dateutil'"; # Converted to throw 2025-10-29
   debian = throw "'debian' has been renamed to/replaced by 'python-debian'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7441c4aa8e3f..dd027e894be8 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3654,8 +3654,6 @@ self: super: with self; {
 
   datashader = callPackage ../development/python-modules/datashader { };
 
-  datashape = callPackage ../development/python-modules/datashape { };
-
   datashaper = callPackage ../development/python-modules/datashaper { };
 
   datasketch = callPackage ../development/python-modules/datasketch { };
