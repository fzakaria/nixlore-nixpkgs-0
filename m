From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] expliot: 0.9.8 -> 0.11.1 + clean
Date: Mon, 22 Sep 2025 16:50:07 +0000
Message-ID: <445273.patch.317dfb9e8c65@nixpkgs.nixlore.dev>
In-Reply-To: <445273@nixpkgs.nixlore.dev>
References: <445273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445273/commits/317dfb9e8c65f4bedd2e528e263dac9ea101588a
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ex/expliot/package.nix | 67 +++++++++--------------------
 1 file changed, 20 insertions(+), 47 deletions(-)

diff --git a/pkgs/by-name/ex/expliot/package.nix b/pkgs/by-name/ex/expliot/package.nix
index ca03735602ec..4cbddc41bd9f 100644
--- a/pkgs/by-name/ex/expliot/package.nix
+++ b/pkgs/by-name/ex/expliot/package.nix
@@ -1,79 +1,52 @@
 {
   lib,
-  fetchFromGitHub,
   fetchFromGitLab,
   python3,
 }:
-let
-  py = python3.override {
-    self = py;
-    packageOverrides = self: super: {
-
-      cmd2 = super.cmd2.overridePythonAttrs (oldAttrs: rec {
-        version = "1.5.0";
-        src = oldAttrs.src.override {
-          inherit version;
-          hash = "sha256-cBqMmXXEq8ReXROQarFJ+Vn4EoaRBjRzI6P4msDoKmI=";
-        };
-        dependencies = oldAttrs.dependencies ++ [
-          python3.pkgs.attrs
-          python3.pkgs.colorama
-        ];
-        doCheck = false;
-      });
-
-      paho-mqtt = super.paho-mqtt.overridePythonAttrs (oldAttrs: rec {
-        version = "1.6.1";
-        src = fetchFromGitHub {
-          inherit (oldAttrs.src) owner repo;
-          tag = "v${version}";
-          hash = "sha256-9nH6xROVpmI+iTKXfwv2Ar1PAmWbEunI3HO0pZyK6Rg=";
-        };
-        build-system = with self; [ setuptools ];
-        doCheck = false;
-      });
-    };
-  };
-in
-with py.pkgs;
-
+with python3.pkgs;
 buildPythonApplication rec {
   pname = "expliot";
-  version = "0.9.8";
+  version = "0.11.1";
   pyproject = true;
 
   src = fetchFromGitLab {
     owner = "expliot_framework";
     repo = "expliot";
     tag = version;
-    hash = "sha256-7Cuj3YKKwDxP2KKueJR9ZO5Bduv+lw0Y87Rw4b0jbGY=";
+    hash = "sha256-aFJVT5vE9YKirZEINKFzYWDffoVgluoUyvMmOifLq1M=";
   };
 
+  build-system = [
+    poetry-core
+  ];
+
   pythonRelaxDeps = [
-    "pymodbus"
-    "pynetdicom"
     "cryptography"
-    "python-can"
-    "pyparsing"
+    "paho-mqtt"
+    "pynetdicom"
+    "setuptools"
+    "xmltodict"
     "zeroconf"
   ];
 
-  build-system = [ setuptools ];
-
   dependencies = [
     aiocoap
     awsiotpythonsdk
     bluepy
-    python-can
     cmd2
     cryptography
+    distro
+    jsonschema
     paho-mqtt
     pyi2cflash
     pymodbus
     pynetdicom
     pyparsing
-    pyserial
     pyspiflash
+    python-can
+    python-magic
+    pyudev
+    setuptools
     upnpy
     xmltodict
     zeroconf
@@ -84,7 +57,7 @@ buildPythonApplication rec {
 
   pythonImportsCheck = [ "expliot" ];
 
-  meta = with lib; {
+  meta = {
     description = "IoT security testing and exploitation framework";
     longDescription = ''
       EXPLIoT is a Framework for security testing and exploiting IoT
@@ -95,8 +68,8 @@ buildPythonApplication rec {
       purpose of the framework i.e. IoT exploitation.
     '';
     homepage = "https://expliot.readthedocs.io/";
-    license = licenses.agpl3Plus;
-    maintainers = with maintainers; [ fab ];
+    license = lib.licenses.agpl3Plus;
+    maintainers = with lib.maintainers; [ fab ];
     mainProgram = "expliot";
   };
 }
