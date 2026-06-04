From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.garminconnect: 0.2.40 -> 0.3.5
Date: Thu, 04 Jun 2026 12:28:21 +0000
Message-ID: <527953.patch.0c1dcefd440b@nixpkgs.nixlore.dev>
In-Reply-To: <527953@nixpkgs.nixlore.dev>
References: <527953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527953/commits/0c1dcefd440b5000d7b919bde708a27a7c912390
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/cyberjunky/python-garminconnect/releases/tag/0.3.5
---
 pkgs/development/python-modules/garminconnect/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/garminconnect/default.nix b/pkgs/development/python-modules/garminconnect/default.nix
index f8505523d217..495c12457311 100644
--- a/pkgs/development/python-modules/garminconnect/default.nix
+++ b/pkgs/development/python-modules/garminconnect/default.nix
@@ -1,22 +1,24 @@
 {
   lib,
   buildPythonPackage,
+  curl-cffi,
   fetchFromGitHub,
   garth,
   pdm-backend,
   requests,
+  ua-generator,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "garminconnect";
-  version = "0.2.40";
+  version = "0.3.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cyberjunky";
     repo = "python-garminconnect";
     tag = finalAttrs.version;
-    hash = "sha256-EAmKrOmnJFn+vTfmAprd5onqW/uyOe/shSB1u0HVrIE=";
+    hash = "sha256-ncQuZq9W94SGoxoLHhyuEW8qMOPqvCCTIi+56k7vOG8=";
   };
 
   pythonRelaxDeps = [ "garth" ];
@@ -24,8 +26,10 @@ buildPythonPackage (finalAttrs: {
   build-system = [ pdm-backend ];
 
   dependencies = [
+    curl-cffi
     garth
     requests
+    ua-generator
   ];
 
   # Tests require a token
