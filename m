From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 39/43] python3Packages.pyflick: drop
Date: Thu, 27 Nov 2025 00:22:10 +0000
Message-ID: <465435.patch.e99479e34e1d@nixpkgs.nixlore.dev>
In-Reply-To: <465435@nixpkgs.nixlore.dev>
References: <465435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465435/commits/e99479e34e1dc4ffb303fb7ce01b138801afd73d
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyflick/default.nix        | 52 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 54 deletions(-)
 delete mode 100644 pkgs/development/python-modules/pyflick/default.nix

diff --git a/pkgs/development/python-modules/pyflick/default.nix b/pkgs/development/python-modules/pyflick/default.nix
deleted file mode 100644
index 8f657c52db51..000000000000
--- a/pkgs/development/python-modules/pyflick/default.nix
+++ /dev/null
@@ -1,52 +0,0 @@
-{
-  lib,
-  aiohttp,
-  buildPythonPackage,
-  fetchFromGitHub,
-  json-api-doc,
-  python-dateutil,
-  setuptools-scm,
-  setuptools,
-}:
-
-buildPythonPackage rec {
-  pname = "pyflick";
-  version = "1.1.3";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "ZephireNZ";
-    repo = "PyFlick";
-    tag = "v${version}";
-    hash = "sha256-JROtklRimr6I1/6+yYaDL6rNGSj7O15nI/C9ZSj6eFo=";
-  };
-
-  pythonRelaxDeps = [ "aiohttp" ];
-
-  build-system = [
-    setuptools
-    setuptools-scm
-  ];
-
-  dependencies = [
-    aiohttp
-    json-api-doc
-    python-dateutil
-  ];
-
-  # no tests implemented
-  doCheck = false;
-
-  pythonImportsCheck = [
-    "pyflick"
-    "pyflick.authentication"
-  ];
-
-  meta = {
-    description = "Python API For Flick Electric in New Zealand";
-    homepage = "https://github.com/ZephireNZ/PyFlick";
-    changelog = "https://github.com/ZephireNZ/PyFlick/releases/tag/v${version}";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ dotlambda ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 8b5e09cf80f6..9488dba5f256 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -327,6 +327,7 @@ mapAliases {
   pyechonest = throw "pyechonest was removed because it was broken and unmaintained"; # added 2025-08-26
   pyezviz = throw "pyeziz has been removed in favor of pyevizapi, where development continues"; # added 2025-06-11
   pyfantom = throw "pyfantom has been removed because it does not work with python3 and has not been updated for 12 years"; # added 2025-03-25
+  pyflick = throw "pyflick was removed because Flick Electric no longer exists"; # added 2025-12-03
   pyflunearyou = throw "'pyflunearyou' has been renamed to/replaced by 'pyoutbreaksnearme'"; # Converted to throw 2025-10-29
   pygame_sdl2 = throw "'pygame_sdl2' has been renamed to/replaced by 'pygame-sdl2'"; # Converted to throw 2025-10-29
   PyGithub = throw "'PyGithub' has been renamed to/replaced by 'pygithub'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index aede3c4a560a..7f1535c2b558 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13289,8 +13289,6 @@ self: super: with self; {
 
   pyflic = callPackage ../development/python-modules/pyflic { };
 
-  pyflick = callPackage ../development/python-modules/pyflick { };
-
   pyflipper = callPackage ../development/python-modules/pyflipper { };
 
   pyfluidsynth = callPackage ../development/python-modules/pyfluidsynth { };
