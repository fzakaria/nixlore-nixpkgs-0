From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/21] python3Packages.aiosendspin: 6.0.5 -> 9.1.1
Date: Fri, 31 Jul 2026 10:02:24 +0000
Message-ID: <547702.patch.57ecf0521ee1@nixpkgs.nixlore.dev>
In-Reply-To: <547702@nixpkgs.nixlore.dev>
References: <547702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547702/commits/57ecf0521ee1c723ededcd693325a96eef5f82a3
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Sendspin/aiosendspin/compare/6.0.5...9.1.1

Changelog: https://github.com/Sendspin/aiosendspin/releases/tag/7.0.0
Changelog: https://github.com/Sendspin/aiosendspin/releases/tag/9.0.0
Changelog: https://github.com/Sendspin/aiosendspin/releases/tag/9.1.0
Changelog: https://github.com/Sendspin/aiosendspin/releases/tag/9.1.1
---
 .../python-modules/aiosendspin/default.nix    | 22 ++++++++++++++++---
 1 file changed, 19 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/aiosendspin/default.nix b/pkgs/development/python-modules/aiosendspin/default.nix
index 0fcad298b890..0b3565a8acf7 100644
--- a/pkgs/development/python-modules/aiosendspin/default.nix
+++ b/pkgs/development/python-modules/aiosendspin/default.nix
@@ -10,10 +10,14 @@
   # dependencies
   aiohttp,
   av,
+  cpace,
+  cryptography,
   mashumaro,
+  noiseprotocol,
   numpy,
   orjson,
   pillow,
+  soxr,
   zeroconf,
 
   # test dependencies
@@ -30,14 +34,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aiosendspin";
-  version = "6.0.5";
+  version = "9.1.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Sendspin";
     repo = "aiosendspin";
     tag = finalAttrs.version;
-    hash = "sha256-veX6MZSqEQb+tEqZTEgdCObLdaVPJEdTFW5Ivmb0TNQ=";
+    hash = "sha256-ZWYUmiAhxzb/B4lRPuEe35tCeuO5tduZXCg6FpW8PlU=";
   };
 
   postPatch = ''
@@ -50,23 +54,35 @@ buildPythonPackage (finalAttrs: {
   ];
 
   nativeBuildInputs = [
-    # https://github.com/Sendspin/aiosendspin/blob/5.3.0/pyproject.toml#L27
+    # https://github.com/Sendspin/aiosendspin/blob/9.1.1/pyproject.toml#L30
     pyprojectVersionPatchHook
   ];
 
   dependencies = [
     aiohttp
+    cpace
+    cryptography
     mashumaro
+    noiseprotocol
     orjson
     zeroconf
   ];
 
   optional-dependencies = {
+    asrc = [
+      av
+      numpy
+      soxr
+    ];
     server = [
       av
       numpy
       pillow
     ];
+    source = [
+      av
+      numpy
+    ];
   };
 
   nativeCheckInputs = [
