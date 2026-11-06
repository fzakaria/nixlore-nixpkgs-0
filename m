From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 092/100] python3Packages.pyialarm: drop
Date: Fri, 06 Nov 2026 01:25:01 +0000
Message-ID: <583840.patch.02b355fb1506@nixpkgs.nixlore.dev>
In-Reply-To: <583840@nixpkgs.nixlore.dev>
References: <583840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583840/commits/02b355fb1506e88b7ad0980638bb10dc68d9fb4b
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyialarm/default.nix       | 41 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 43 deletions(-)
 delete mode 100644 pkgs/development/python-modules/pyialarm/default.nix

diff --git a/pkgs/development/python-modules/pyialarm/default.nix b/pkgs/development/python-modules/pyialarm/default.nix
deleted file mode 100644
index c728b3635279..000000000000
--- a/pkgs/development/python-modules/pyialarm/default.nix
+++ /dev/null
@@ -1,41 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  dicttoxml2,
-  fetchFromGitHub,
-  xmltodict,
-  setuptools,
-}:
-
-buildPythonPackage (finalAttrs: {
-  pname = "pyialarm";
-  version = "2.2.0";
-
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "RyuzakiKK";
-    repo = "pyialarm";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-rOdeYewjoFVbHdNPHN6ZC2g6X5yr84/JFE6tGSDIoRU=";
-  };
-
-  build-system = [ setuptools ];
-
-  dependencies = [
-    dicttoxml2
-    xmltodict
-  ];
-
-  # Project has no tests
-  doCheck = false;
-
-  pythonImportsCheck = [ "pyialarm" ];
-
-  meta = {
-    description = "Python library to interface with Antifurto365 iAlarm systems";
-    homepage = "https://github.com/RyuzakiKK/pyialarm";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ fab ];
-  };
-})
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index ba7d143fe431..d66471f6a7fa 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -584,6 +584,7 @@ mapAliases {
   pyheif = throw "pyheif has been removed due to lack of upstream maintenance and breakage. Use `pillow-heif` instead."; # added 2025-09-17
   pyhidra = throw "'pyhidra' has been removed as it was incorporated into upstream and renamed 'pyghidra'"; # Added 2026-04-21
   pyhiveapi = throw "'pyhiveapi' has been renamed to/replaced by 'pyhive-integration'"; # Converted to throw 2025-10-29
+  pyialarm = throw "'pyialarm' has been removed because it was unmaintained and Home Assistant switched to pyasyncialarm"; # Added 2026-11-06
   pyialarmxr = throw "'pyialarmxr' has been renamed to/replaced by 'pyialarmxr-homeassistant'"; # Converted to throw 2025-10-29
   PyICU = throw "'PyICU' has been renamed to/replaced by 'pyicu'"; # Converted to throw 2025-10-29
   pyitachip2ir = throw "'pyitachip2ir' has been removed in favor of 'pyitachip2ir2'"; # Added 2026-10-31
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2c93412a49f4..1c94b4a661ad 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15359,8 +15359,6 @@ self: super: with self; {
 
   pyi2cflash = callPackage ../development/python-modules/pyi2cflash { };
 
-  pyialarm = callPackage ../development/python-modules/pyialarm { };
-
   pyiceberg = callPackage ../development/python-modules/pyiceberg { };
 
   pyiceberg-core = callPackage ../development/python-modules/pyiceberg-core {
