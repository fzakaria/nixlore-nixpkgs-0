From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 097/100] python3Packages.mypermobil: drop
Date: Wed, 05 Aug 2026 17:38:43 +0000
Message-ID: <549606.patch.5178448aebd0@nixpkgs.nixlore.dev>
In-Reply-To: <549606@nixpkgs.nixlore.dev>
References: <549606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549606/commits/5178448aebd0e5aaaad221c891c97a0c4bc80700
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/mypermobil/default.nix     | 55 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 57 deletions(-)
 delete mode 100644 pkgs/development/python-modules/mypermobil/default.nix

diff --git a/pkgs/development/python-modules/mypermobil/default.nix b/pkgs/development/python-modules/mypermobil/default.nix
deleted file mode 100644
index 616af8a8c06b..000000000000
--- a/pkgs/development/python-modules/mypermobil/default.nix
+++ /dev/null
@@ -1,55 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  pythonAtLeast,
-  setuptools,
-  aiocache,
-  aiohttp,
-  aiounittest,
-  pytestCheckHook,
-}:
-
-buildPythonPackage rec {
-  pname = "mypermobil";
-  version = "0.1.8";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "Permobil-Software";
-    repo = "mypermobil";
-    tag = "v${version}";
-    hash = "sha256-linnaRyA45EzqeSeNmvIE5gXkHA2F504U1++QBeRa90=";
-  };
-
-  build-system = [ setuptools ];
-
-  dependencies = [
-    aiocache
-    aiohttp
-  ];
-
-  pythonImportsCheck = [ "mypermobil" ];
-
-  nativeCheckInputs = [
-    aiounittest
-    pytestCheckHook
-  ];
-
-  disabledTests = [
-    # requires networking
-    "test_region"
-  ]
-  ++ lib.optionals (pythonAtLeast "3.13") [
-    # AssertionError: MyPermobilAPIException not raised
-    "test_request_item_404"
-  ];
-
-  meta = {
-    changelog = "https://github.com/Permobil-Software/mypermobil/releases/tag/v${version}";
-    description = "Python wrapper for the MyPermobil API";
-    homepage = "https://github.com/Permobil-Software/mypermobil";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ dotlambda ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index b800a7daae0d..fda53ed5b96e 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -410,6 +410,7 @@ mapAliases {
   mullvad-closest = throw "'mullvad-closest' has been removed as it was unmaintained. Consider using 'mullvad-compass' instead."; # Added 2026-01-13
   multi_key_dict = throw "'multi_key_dict' has been renamed to/replaced by 'multi-key-dict'"; # Converted to throw 2025-10-29
   mutag = throw "mutag has been removed because it is unmaintained since 2018"; # added 2025-05-25
+  mypermobil = throw "'mypermobil' was removed because Home Assistant dropped the integration"; # added 2026-08-05
   mysql-connector = mysql-connector-python; # added 2026-06-21
   napari-npe2 = warnAlias "napari-npe2 has been renamed to 'npe2'" npe2; # added 2026-07-28
   net2grid = throw "'net2grid' has been renamed to/replaced by 'gridnet'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 91b95c5a5475..0f918644ae69 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11111,8 +11111,6 @@ self: super: with self; {
 
   myjwt = callPackage ../development/python-modules/myjwt { };
 
-  mypermobil = callPackage ../development/python-modules/mypermobil { };
-
   mypy = callPackage ../development/python-modules/mypy { };
 
   inherit (callPackage ../development/python-modules/mypy-boto3 { })
