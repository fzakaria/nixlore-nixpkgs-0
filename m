From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pyosohotwaterapi: remove
Date: Tue, 29 Sep 2026 09:56:38 +0000
Message-ID: <568200.patch.9c8fe8c251f5@nixpkgs.nixlore.dev>
In-Reply-To: <568200@nixpkgs.nixlore.dev>
References: <568200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568200/commits/9c8fe8c251f5034ea0d3f2963fb113b98ec8e64c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Replaced by pyosoenergyapi
---
 .../pyosohotwaterapi/default.nix              | 51 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 53 deletions(-)
 delete mode 100644 pkgs/development/python-modules/pyosohotwaterapi/default.nix

diff --git a/pkgs/development/python-modules/pyosohotwaterapi/default.nix b/pkgs/development/python-modules/pyosohotwaterapi/default.nix
deleted file mode 100644
index e342f2d8f2fa..000000000000
--- a/pkgs/development/python-modules/pyosohotwaterapi/default.nix
+++ /dev/null
@@ -1,51 +0,0 @@
-{
-  lib,
-  aiohttp,
-  buildPythonPackage,
-  fetchFromGitHub,
-  loguru,
-  numpy,
-  setuptools,
-  unasync,
-  urllib3,
-  writableTmpDirAsHomeHook,
-}:
-
-buildPythonPackage rec {
-  pname = "pyosohotwaterapi";
-  version = "1.2.4";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "osohotwateriot";
-    repo = "apyosohotwaterapi";
-    tag = version;
-    hash = "sha256-hpbmiSOLawKVSh7BGV70bRi45HCDKmdxEEhCOdJuIww=";
-  };
-
-  build-system = [
-    setuptools
-    unasync
-    writableTmpDirAsHomeHook
-  ];
-
-  dependencies = [
-    aiohttp
-    loguru
-    numpy
-    urllib3
-  ];
-
-  # Module has no tests
-  doCheck = false;
-
-  pythonImportsCheck = [ "apyosoenergyapi" ];
-
-  meta = {
-    description = "Module for using the OSO Hotwater API";
-    homepage = "https://github.com/osohotwateriot/apyosohotwaterapi";
-    changelog = "https://github.com/osohotwateriot/apyosohotwaterapi/releases/tag/${src.tag}";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ fab ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index b550b21f511a..18509987d792 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -560,6 +560,7 @@ mapAliases {
   pynslookup = throw "'pynslookup' has been renamed to 'nslookup'"; # Added 2026-08-10
   pyobject = throw "'pyobject' has been removed because it was only supporting python 2"; # Added 2026-01-24
   pyosmium = warnAlias "'pyosmium' has been renamed to 'osmium'" osmium; # Added 2026-07-27
+  pyosohotwaterapi = throw "'pyosohotwaterapi' has been renamed to 'pyosoenergyapi'"; # Added 2026-09-29
   pyownet = throw "pyownet was removed because Home Assistant switched to aio-ownet"; # added 2025-10-31
   pypcap = throw "pypcap has been removed because it is broken and unmaintained upstream."; # added 2025-06-18
   pyqldb = throw "pyqldb has been removed, because the underlying service is reaching end of support"; # added 2025-07-30
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ef18a7b2f4d5..1d034c585528 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15762,8 +15762,6 @@ self: super: with self; {
 
   pyosoenergyapi = callPackage ../development/python-modules/pyosoenergyapi { };
 
-  pyosohotwaterapi = callPackage ../development/python-modules/pyosohotwaterapi { };
-
   pyotb = callPackage ../development/python-modules/pyotb { };
 
   pyotgw = callPackage ../development/python-modules/pyotgw { };
