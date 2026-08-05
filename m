From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 096/100] python3Packages.pyvizio: drop
Date: Wed, 05 Aug 2026 17:38:42 +0000
Message-ID: <549606.patch.a4a0fc812813@nixpkgs.nixlore.dev>
In-Reply-To: <549606@nixpkgs.nixlore.dev>
References: <549606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549606/commits/a4a0fc81281360aaa6ed672462a645e8290dbb05
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyvizio/default.nix        | 50 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 52 deletions(-)
 delete mode 100644 pkgs/development/python-modules/pyvizio/default.nix

diff --git a/pkgs/development/python-modules/pyvizio/default.nix b/pkgs/development/python-modules/pyvizio/default.nix
deleted file mode 100644
index 1ec483044d8b..000000000000
--- a/pkgs/development/python-modules/pyvizio/default.nix
+++ /dev/null
@@ -1,50 +0,0 @@
-{
-  lib,
-  aiohttp,
-  buildPythonPackage,
-  click,
-  fetchPypi,
-  jsonpickle,
-  requests,
-  setuptools,
-  tabulate,
-  xmltodict,
-  zeroconf,
-}:
-
-buildPythonPackage (finalAttrs: {
-  pname = "pyvizio";
-  version = "0.1.64";
-  pyproject = true;
-
-  src = fetchPypi {
-    inherit (finalAttrs) pname version;
-    hash = "sha256-P31vxmpaaPYxpKZPXoXDmNi4iNycTJdlXLGa7XjRLeY=";
-  };
-
-  build-system = [ setuptools ];
-
-  dependencies = [
-    aiohttp
-    click
-    jsonpickle
-    requests
-    tabulate
-    xmltodict
-    zeroconf
-  ];
-
-  # Project has no tests
-  doCheck = false;
-
-  pythonImportsCheck = [ "pyvizio" ];
-
-  meta = {
-    description = "Python client for Vizio SmartCast";
-    homepage = "https://github.com/vkorn/pyvizio";
-    changelog = "https://github.com/raman325/pyvizio/releases/tag/v${finalAttrs.version}";
-    license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ fab ];
-    mainProgram = "pyvizio";
-  };
-})
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 27bdc7782dfa..b800a7daae0d 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -587,6 +587,7 @@ mapAliases {
   pyupdate = throw "'pyupdate' has been removed because it was unused and unmaintained upstream"; # added 2026-06-11
   pyvicare-neo = throw "'pyvicare-neo' has been renamed to/replaced by 'pyvicare'"; # Converted to throw 2025-10-29
   PyVirtualDisplay = throw "'PyVirtualDisplay' has been renamed to/replaced by 'pyvirtualdisplay'"; # Converted to throw 2025-10-29
+  pyvizio = throw "'pyvizio' was removed because Home Assistant switched to 'vizaio'"; # added 2026-08-05
   pyvoro = throw "pyvoro has been removed because it is unmaintained upstream and has been marked as broken since 2023."; # Added 2025-10-11
   pywal = pywal16; # added 2026-02-01
   pywlroots = throw "pywlroots has been removed because it was no longer used by anything"; # added 2026-02-25
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index fddcb4d3036f..91b95c5a5475 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17159,8 +17159,6 @@ self: super: with self; {
 
   pyviz-comms = callPackage ../development/python-modules/pyviz-comms { };
 
-  pyvizio = callPackage ../development/python-modules/pyvizio { };
-
   pyvlx = callPackage ../development/python-modules/pyvlx { };
 
   pyvmomi = callPackage ../development/python-modules/pyvmomi { };
