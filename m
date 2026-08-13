From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.modbus-connection: 3.9.0 -> 4.6.1
Date: Thu, 13 Aug 2026 02:21:07 +0000
Message-ID: <552093.patch.15816d6634fc@nixpkgs.nixlore.dev>
In-Reply-To: <552093@nixpkgs.nixlore.dev>
References: <552093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552093/commits/15816d6634fcc869bae5cfb99be7d48d6f8a9785
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/home-assistant-libs/modbus-connection/releases/tag/4.0.0
https://github.com/home-assistant-libs/modbus-connection/releases/tag/4.1.0
https://github.com/home-assistant-libs/modbus-connection/releases/tag/4.2.0
https://github.com/home-assistant-libs/modbus-connection/releases/tag/4.3.0
https://github.com/home-assistant-libs/modbus-connection/releases/tag/4.4.0
https://github.com/home-assistant-libs/modbus-connection/releases/tag/4.5.0
https://github.com/home-assistant-libs/modbus-connection/releases/tag/4.5.1
https://github.com/home-assistant-libs/modbus-connection/releases/tag/4.6.0
https://github.com/home-assistant-libs/modbus-connection/releases/tag/4.6.1
---
 .../python-modules/modbus-connection/default.nix          | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/modbus-connection/default.nix b/pkgs/development/python-modules/modbus-connection/default.nix
index 7ba1641e9cd2..970eb426895d 100644
--- a/pkgs/development/python-modules/modbus-connection/default.nix
+++ b/pkgs/development/python-modules/modbus-connection/default.nix
@@ -12,7 +12,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "modbus-connection";
-  version = "3.9.0";
+  version = "4.6.1";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -20,7 +20,7 @@ buildPythonPackage (finalAttrs: {
     owner = "home-assistant-libs";
     repo = "modbus-connection";
     tag = finalAttrs.version;
-    hash = "sha256-WmPjIAxC9e6tYxPJSQpvdhUNj2tbYim5e1RP5MIiL9M=";
+    hash = "sha256-oQgBOyNu0FQeZ1IzUfR6YqlKY0xt1rqVFGIxCZuAOmw=";
   };
 
   nativeBuildInputs = [
@@ -39,7 +39,8 @@ buildPythonPackage (finalAttrs: {
     tmodbus = [
       tmodbus
     ]
-    ++ tmodbus.optional-dependencies.async-serial;
+    ++ tmodbus.optional-dependencies.async-serial
+    ++ tmodbus.optional-dependencies.security;
   };
 
   nativeCheckInputs = [
@@ -50,6 +51,7 @@ buildPythonPackage (finalAttrs: {
 
   disabledTests = [
     # tries to git clone https://github.com/sunspec/models
+    "test_generated_layout_matches_a_real_device"
     "test_official_model_catalogue_generates_and_imports"
   ];
 
