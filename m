From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 030/100] python3Packages.modbus-connection: 4.10.0 -> 4.12.3
Date: Wed, 07 Oct 2026 16:29:36 +0000
Message-ID: <571402.patch.2b117218ea84@nixpkgs.nixlore.dev>
In-Reply-To: <571402@nixpkgs.nixlore.dev>
References: <571402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571402/commits/2b117218ea8428f5d577dc79651b52a8bcf14c05
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/home-assistant-libs/modbus-connection/releases/tag/4.12.3
---
 .../python-modules/modbus-connection/default.nix   | 14 ++------------
 1 file changed, 2 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/modbus-connection/default.nix b/pkgs/development/python-modules/modbus-connection/default.nix
index 7499d6c24ffb..2f1d30b23dbc 100644
--- a/pkgs/development/python-modules/modbus-connection/default.nix
+++ b/pkgs/development/python-modules/modbus-connection/default.nix
@@ -1,7 +1,6 @@
 {
   buildPythonPackage,
   fetchFromGitHub,
-  fetchpatch,
   gitMinimal,
   hatchling,
   lib,
@@ -14,7 +13,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "modbus-connection";
-  version = "4.10.0";
+  version = "4.12.3";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -22,18 +21,9 @@ buildPythonPackage (finalAttrs: {
     owner = "home-assistant-libs";
     repo = "modbus-connection";
     tag = finalAttrs.version;
-    hash = "sha256-7k1JRIbxgN8EGbs6j0BxQiiqiBBq3s3OLUjJ7smd5hc=";
+    hash = "sha256-6Wl/lWdpG+tqWtMMsL1H5L8l12+5T/o5N22jStRIDxk=";
   };
 
-  patches = [
-    # https://github.com/home-assistant-libs/modbus-connection/pull/228
-    (fetchpatch {
-      name = "tmodbus-0.6.2-compat.patch";
-      url = "https://github.com/home-assistant-libs/modbus-connection/commit/34631716aaa0330f915ad58a351ddaaef123e7cf.patch";
-      hash = "sha256-Oi47zSOaTPTLhrErBF9LwzixLh6+UpUS5rOvGoQbL4w=";
-    })
-  ];
-
   nativeBuildInputs = [
     pyprojectVersionPatchHook
   ];
