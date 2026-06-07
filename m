From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pcbnewtransition: drop
Date: Sun, 07 Jun 2026 08:08:08 +0000
Message-ID: <529058.patch.85f6b890aa23@nixpkgs.nixlore.dev>
In-Reply-To: <529058@nixpkgs.nixlore.dev>
References: <529058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529058/commits/85f6b890aa234de2938135f904395608e368fe34
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ki/kikit/default.nix             |  2 --
 .../pcbnewtransition/default.nix              | 35 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 --
 4 files changed, 1 insertion(+), 39 deletions(-)
 delete mode 100644 pkgs/development/python-modules/pcbnewtransition/default.nix

diff --git a/pkgs/by-name/ki/kikit/default.nix b/pkgs/by-name/ki/kikit/default.nix
index 91e020fb0df0..a6eef668a309 100644
--- a/pkgs/by-name/ki/kikit/default.nix
+++ b/pkgs/by-name/ki/kikit/default.nix
@@ -14,7 +14,6 @@
   pytestCheckHook,
   commentjson,
   wxpython,
-  pcbnewtransition,
   pybars3,
   versioneer,
   shapely,
@@ -61,7 +60,6 @@ buildPythonApplication (finalAttrs: {
     commentjson
     # https://github.com/yaqwsx/KiKit/issues/575
     wxpython
-    pcbnewtransition
     pybars3
     shapely
     # https://github.com/yaqwsx/KiKit/issues/576
diff --git a/pkgs/development/python-modules/pcbnewtransition/default.nix b/pkgs/development/python-modules/pcbnewtransition/default.nix
deleted file mode 100644
index 2a44d6903c94..000000000000
--- a/pkgs/development/python-modules/pcbnewtransition/default.nix
+++ /dev/null
@@ -1,35 +0,0 @@
-{
-  buildPythonPackage,
-  fetchPypi,
-  lib,
-  kicad,
-  versioneer,
-}:
-buildPythonPackage rec {
-  pname = "pcbnewtransition";
-  version = "0.5.2";
-  format = "setuptools";
-
-  src = fetchPypi {
-    inherit pname;
-    inherit version;
-    hash = "sha256-zLnvbu0G2mJKCHLCjbIKHBqSfdEyhR+1afkOFU++TfI=";
-  };
-
-  propagatedBuildInputs = [ kicad ];
-
-  nativeBuildInputs = [ versioneer ];
-
-  pythonImportsCheck = [ "pcbnewTransition" ];
-
-  meta = {
-    description = "Library that allows you to support both, KiCad 5, 6 and 7 in your plugins";
-    homepage = "https://github.com/yaqwsx/pcbnewTransition";
-    changelog = "https://github.com/yaqwsx/pcbnewTransition/releases/tag/v${version}";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [
-      jfly
-      matusf
-    ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index eabba51a9764..e5ae84b3efe2 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -476,6 +476,7 @@ mapAliases {
   patator = throw "'patator' has been removed as it was dependant on removed packages and broken"; # Added 2025-12-30
   pathpy = throw "'pathpy' has been renamed to/replaced by 'path'"; # Converted to throw 2025-10-29
   pcbnew-transition = throw "'pcbnew-transition' has been renamed to/replaced by 'pcbnewtransition'"; # Converted to throw 2025-10-29
+  pcbnewtransition = throw "'pcbnewtransition' has been removed as it is unmaintained and incompatible with KiCad 10+"; # Added 2026-08-30
   pdfminer = throw "'pdfminer' has been renamed to/replaced by 'pdfminer-six'"; # Converted to throw 2025-10-29
   peakrdl = throw "'peakrdl' has been renamed to/replaced by 'peakrdl-cli'"; # added 2026-07-14
   pep257 = throw "'pep257' has been renamed to/replaced by 'pydocstyle'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d812fe4e5e9a..34134a1000ac 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13227,8 +13227,6 @@ self: super: with self; {
     inherit (pkgs) libpcap; # Avoid confusion with python package of the same name
   };
 
-  pcbnewtransition = callPackage ../development/python-modules/pcbnewtransition { };
-
   pcffont = callPackage ../development/python-modules/pcffont { };
 
   pcodec = callPackage ../development/python-modules/pcodec { };
