From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.gpy: remove at 1.13.2
Date: Sun, 02 Nov 2025 21:04:58 +0000
Message-ID: <457904.patch.7338e96ef0c5@nixpkgs.nixlore.dev>
In-Reply-To: <457904@nixpkgs.nixlore.dev>
References: <457904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457904/commits/7338e96ef0c5488c733ad3512672b09acd88b516
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Package depends on python313Packages.paramz, which was removed due to Numpy 2.x incompatibility.
---
 .../python-modules/gpy/default.nix            | 68 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 70 deletions(-)
 delete mode 100644 pkgs/development/python-modules/gpy/default.nix

diff --git a/pkgs/development/python-modules/gpy/default.nix b/pkgs/development/python-modules/gpy/default.nix
deleted file mode 100644
index b08291c3c878..000000000000
--- a/pkgs/development/python-modules/gpy/default.nix
+++ /dev/null
@@ -1,68 +0,0 @@
-{
-  lib,
-  stdenv,
-  buildPythonPackage,
-  fetchFromGitHub,
-  pythonOlder,
-  pytestCheckHook,
-  setuptools,
-  numpy,
-  scipy,
-  six,
-  paramz,
-  matplotlib,
-  cython,
-}:
-
-buildPythonPackage rec {
-  pname = "gpy";
-  version = "1.13.2";
-  pyproject = true;
-
-  disabled = pythonOlder "3.9";
-
-  src = fetchFromGitHub {
-    owner = "SheffieldML";
-    repo = "GPy";
-    tag = "v${version}";
-    hash = "sha256-kggXePDKJcgw8qwLIBTxbwhiLw2H4dkx7082FguKP0Y=";
-  };
-
-  pythonRelaxDeps = [
-    "paramz"
-    "scipy"
-  ];
-
-  nativeBuildInputs = [ setuptools ];
-  buildInputs = [ cython ];
-  propagatedBuildInputs = [
-    numpy
-    scipy
-    six
-    paramz
-    matplotlib
-  ];
-  nativeCheckInputs = [ pytestCheckHook ];
-
-  # Rebuild cython-generated .c files to ensure compatibility
-  preBuild = ''
-    for fn in $(find . -name '*.pyx'); do
-      echo $fn | sed 's/\.\.pyx$/\.c/' | xargs ${cython}/bin/cython -3
-    done
-  '';
-
-  disabledTests = lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64) [
-    # Rounding difference break comparison
-    "TestGradientMultiOutputGPModel"
-  ];
-
-  pythonImportsCheck = [ "GPy" ];
-
-  meta = with lib; {
-    description = "Gaussian process framework in Python";
-    homepage = "https://sheffieldml.github.io/GPy";
-    changelog = "https://github.com/SheffieldML/GPy/releases/tag/v${version}";
-    license = licenses.bsd3;
-    maintainers = with maintainers; [ bcdarwin ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 60a24283044d..1ef59ccb73bc 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -185,6 +185,7 @@ mapAliases {
   googleapis_common_protos = throw "'googleapis_common_protos' has been renamed to/replaced by 'googleapis-common-protos'"; # Converted to throw 2025-10-29
   gpapi = throw "'gpapi' has been superseded by google-api-python-client"; # Added 2025-11-09
   gplaycli = throw "'gplaycli' has been removed as it was broken and lacked maintenance"; # Added 2025-11-09
+  gpy = throw "'gpy' has been removed as it is based on 'paramz', which was removed"; # added 2025-11-10
   gradient_statsd = throw "'gradient_statsd' has been renamed to/replaced by 'gradient-statsd'"; # Converted to throw 2025-10-29
   grappelli_safe = throw "'grappelli_safe' has been renamed to/replaced by 'grappelli-safe'"; # Converted to throw 2025-10-29
   groestlcoin_hash = throw "'groestlcoin_hash' has been renamed to/replaced by 'groestlcoin-hash'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 34ed3f19e912..92dc87404a66 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6314,8 +6314,6 @@ self: super: with self; {
 
   gpxpy = callPackage ../development/python-modules/gpxpy { };
 
-  gpy = callPackage ../development/python-modules/gpy { };
-
   gpytorch = callPackage ../development/python-modules/gpytorch { };
 
   gql = callPackage ../development/python-modules/gql { };
