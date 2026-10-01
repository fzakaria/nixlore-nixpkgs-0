From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pymavlink: migrate to finalAttrs
Date: Thu, 01 Oct 2026 22:55:25 +0000
Message-ID: <569217.patch.baee5a3a077d@nixpkgs.nixlore.dev>
In-Reply-To: <569217@nixpkgs.nixlore.dev>
References: <569217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569217/commits/baee5a3a077d92f57e1c25def5d64160a4fe5f07
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pymavlink/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pymavlink/default.nix b/pkgs/development/python-modules/pymavlink/default.nix
index 4459d087f65b..1b5aec3f85d0 100644
--- a/pkgs/development/python-modules/pymavlink/default.nix
+++ b/pkgs/development/python-modules/pymavlink/default.nix
@@ -8,13 +8,13 @@
   setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "pymavlink";
   version = "2.4.50";
   pyproject = true;
 
   src = fetchPypi {
-    inherit pname version;
+    inherit (finalAttrs) pname version;
     hash = "sha256-jWWosFspcbq+70tsp0okenInb2L3VZRmxk6W7OfxAGI=";
   };
 
@@ -39,11 +39,11 @@ buildPythonPackage rec {
   meta = {
     description = "Python MAVLink interface and utilities";
     homepage = "https://github.com/ArduPilot/pymavlink";
-    changelog = "https://github.com/ArduPilot/pymavlink/releases/tag/${version}";
+    changelog = "https://github.com/ArduPilot/pymavlink/releases/tag/${finalAttrs.version}";
     license = with lib.licenses; [
       lgpl3Plus
       mit
     ];
     maintainers = with lib.maintainers; [ lopsided98 ];
   };
-}
+})
