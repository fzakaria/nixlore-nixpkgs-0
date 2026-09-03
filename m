From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.paranoid-crypto: drop
Date: Thu, 03 Sep 2026 08:55:11 +0000
Message-ID: <559441.patch.1ccc00ccc5a8@nixpkgs.nixlore.dev>
In-Reply-To: <559441@nixpkgs.nixlore.dev>
References: <559441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559441/commits/1ccc00ccc5a814e6ff2130e7f3a180eeb738ba4a
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Google archived it: https://github.com/google/paranoid_crypto
---
 .../paranoid-crypto/default.nix               | 66 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 68 deletions(-)
 delete mode 100644 pkgs/development/python-modules/paranoid-crypto/default.nix

diff --git a/pkgs/development/python-modules/paranoid-crypto/default.nix b/pkgs/development/python-modules/paranoid-crypto/default.nix
deleted file mode 100644
index 0b8c787ad1a6..000000000000
--- a/pkgs/development/python-modules/paranoid-crypto/default.nix
+++ /dev/null
@@ -1,66 +0,0 @@
-{
-  lib,
-  absl-py,
-  buildPythonPackage,
-  cryptography,
-  fetchFromGitHub,
-  fpylll,
-  gmpy,
-  protobuf,
-  pybind11,
-  pytestCheckHook,
-  scipy,
-  sympy,
-}:
-
-buildPythonPackage {
-  pname = "paranoid-crypto";
-  version = "unstable-20220819";
-  format = "setuptools";
-
-  src = fetchFromGitHub {
-    owner = "google";
-    repo = "paranoid_crypto";
-    # https://github.com/google/paranoid_crypto/issues/11
-    rev = "8abccc1619748b93979d1c26234b90d26e88a12e";
-    hash = "sha256-4yF7WAFAGGhvWTV/y5dGVA/+9r1dqrXU/0/6Edgw3ow=";
-  };
-
-  nativeBuildInputs = [
-    protobuf
-    pybind11
-  ];
-
-  propagatedBuildInputs = [
-    absl-py
-    cryptography
-    gmpy
-    scipy
-    sympy
-    protobuf
-  ];
-
-  nativeCheckInputs = [
-    fpylll
-    pytestCheckHook
-  ];
-
-  postPatch = ''
-    substituteInPlace requirements.txt \
-      --replace "protobuf==3.20.*" "protobuf"
-  '';
-
-  disabledTestPaths = [
-    # Import issue
-    "paranoid_crypto/lib/randomness_tests/"
-  ];
-
-  pythonImportsCheck = [ "paranoid_crypto" ];
-
-  meta = {
-    description = "Library contains checks for well known weaknesses on cryptographic artifacts";
-    homepage = "https://github.com/google/paranoid_crypto";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ fab ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 2779c801ec9d..ac89b8a2f06b 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -470,6 +470,7 @@ mapAliases {
   pam = throw "'pam' has been renamed to/replaced by 'python-pam'"; # Converted to throw 2025-10-29
   pandas-ta = throw "pandas-ta has been removed: abandoned upstream"; # added 2026-07-20
   paramz = throw "'paramz' has been removed as it is incompatible with Numpy 2"; # added 2025-11-10
+  paranoid-crypto = throw "'paranoid-crypto' has been removed because Google archived the unmaintained project."; # Added 2026-09-02
   parselmouth = praat-parselmouth; # added 2026-07-26
   password-entropy = warnAlias "'password-entropy' has been renamed to 'data-password-entropy'" data-password-entropy; # Added 2026-07-26
   PasteDeploy = throw "'PasteDeploy' has been renamed to/replaced by 'pastedeploy'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 624cbb6d9c27..3d3258dba490 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13123,8 +13123,6 @@ self: super: with self; {
 
   paramiko = callPackage ../development/python-modules/paramiko { };
 
-  paranoid-crypto = callPackage ../development/python-modules/paranoid-crypto { };
-
   parfive = callPackage ../development/python-modules/parfive { };
 
   parquet = callPackage ../development/python-modules/parquet { };
