From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.garth: 0.6.3 -> 0.7.9
Date: Wed, 18 Mar 2026 17:14:50 +0000
Message-ID: <501075.patch.84f7e4607f1c@nixpkgs.nixlore.dev>
In-Reply-To: <501075@nixpkgs.nixlore.dev>
References: <501075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501075/commits/84f7e4607f1cb30f4c2f401e0d99ac3d223da988
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/matin/garth/releases/tag/0.7.9
---
 pkgs/development/python-modules/garth/default.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/garth/default.nix b/pkgs/development/python-modules/garth/default.nix
index a8d27a8904df..4519ae336514 100644
--- a/pkgs/development/python-modules/garth/default.nix
+++ b/pkgs/development/python-modules/garth/default.nix
@@ -4,21 +4,23 @@
   fetchPypi,
   freezegun,
   hatchling,
+  logfire,
+  pydantic-settings,
   pydantic,
   pytest-vcr,
   pytestCheckHook,
-  requests,
   requests-oauthlib,
+  requests,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "garth";
-  version = "0.6.3";
+  version = "0.7.9";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-UZ1LUylEY4ZSu3QO5E3PNuHSNDIa7PCF7dfxqB6mb2k=";
+    hash = "sha256-vLNoLl6Z5w7n6u//desPqtgRCqEx66T/EiLXcFDN6Z4=";
   };
 
   pythonRelaxDeps = [ "requests-oauthlib" ];
@@ -26,7 +28,9 @@ buildPythonPackage (finalAttrs: {
   build-system = [ hatchling ];
 
   dependencies = [
+    logfire
     pydantic
+    pydantic-settings
     requests
     requests-oauthlib
   ];
