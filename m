From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.tika: modernize
Date: Sun, 06 Sep 2026 13:57:03 +0000
Message-ID: <560555.patch.c6998ee86ff5@nixpkgs.nixlore.dev>
In-Reply-To: <560555@nixpkgs.nixlore.dev>
References: <560555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560555/commits/c6998ee86ff58bfe92976d04605365e673c66aaa
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tika/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/tika/default.nix b/pkgs/development/python-modules/tika/default.nix
index 9805ee6e12cc..68ef8027ca24 100644
--- a/pkgs/development/python-modules/tika/default.nix
+++ b/pkgs/development/python-modules/tika/default.nix
@@ -7,13 +7,15 @@
   requests,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "tika";
   version = "3.1.0";
   pyproject = true;
 
+  __structuredAttrs = true;
+
   src = fetchPypi {
-    inherit pname version;
+    inherit (finalAttrs) pname version;
     hash = "sha256-TDpATD2EZDfJQtam/Xtx1QKFaQ+uVImqim8A/5zND8c=";
   };
 
@@ -26,7 +28,7 @@ buildPythonPackage rec {
 
   # Requires network
   doCheck = false;
-  pythonImportsCheck = [ pname ];
+  pythonImportsCheck = [ "tika" ];
 
   meta = {
     description = "Python binding to the Apache Tika™ REST services";
@@ -35,4 +37,4 @@ buildPythonPackage rec {
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ Flakebi ];
   };
-}
+})
