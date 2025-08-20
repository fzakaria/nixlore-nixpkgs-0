From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 046/100] python313Packages.pydevccu: 0.1.11 -> 0.1.15
Date: Wed, 20 Aug 2025 16:39:51 +0000
Message-ID: <435318.patch.2e084b8810f8@nixpkgs.nixlore.dev>
In-Reply-To: <435318@nixpkgs.nixlore.dev>
References: <435318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435318/commits/2e084b8810f8047467c15a8de40f1996a9f3a993
X-GitHub-Login: MultisampledNight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/SukramJ/pydevccu/releases/tag/0.1.15
---
 pkgs/development/python-modules/pydevccu/default.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pydevccu/default.nix b/pkgs/development/python-modules/pydevccu/default.nix
index 3441611d1f0b..c7c72dd62b46 100644
--- a/pkgs/development/python-modules/pydevccu/default.nix
+++ b/pkgs/development/python-modules/pydevccu/default.nix
@@ -2,13 +2,14 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  orjson,
   pythonOlder,
   setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "pydevccu";
-  version = "0.1.11";
+  version = "0.1.15";
   pyproject = true;
 
   disabled = pythonOlder "3.13";
@@ -17,7 +18,7 @@ buildPythonPackage rec {
     owner = "SukramJ";
     repo = "pydevccu";
     tag = version;
-    hash = "sha256-Ar9KNOkiy60HTGKz8br701v8xF470dz1jv8sp/CZbpw=";
+    hash = "sha256-wyv/ObAIZmkiytNSVNfbM8M5rkJc5czc1N6PJJd5A6Q=";
   };
 
   postPatch = ''
@@ -25,8 +26,12 @@ buildPythonPackage rec {
       --replace-fail "setuptools==75.6.0" setuptools
   '';
 
+  pythonRelaxDeps = [ "orjson" ];
+
   build-system = [ setuptools ];
 
+  dependencies = [ orjson ];
+
   # Module has no tests
   doCheck = false;
 
