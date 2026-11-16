From: "Xu Colin" <colinxu2020@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.openpyxl: modernize
Date: Mon, 16 Nov 2026 01:25:20 +0000
Message-ID: <588837.patch.54c6ba23d621@nixpkgs.nixlore.dev>
In-Reply-To: <588837@nixpkgs.nixlore.dev>
References: <588837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588837/commits/54c6ba23d621e5ca248a8e31b9e61330dbdd2538
X-GitHub-Login: colinxu2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Xu Colin <colinxu2020@gmail.com>
---
 pkgs/development/python-modules/openpyxl/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/openpyxl/default.nix b/pkgs/development/python-modules/openpyxl/default.nix
index 00aa8864f6fa..a4ac5c60b540 100644
--- a/pkgs/development/python-modules/openpyxl/default.nix
+++ b/pkgs/development/python-modules/openpyxl/default.nix
@@ -10,7 +10,7 @@
   setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "openpyxl";
   version = "3.1.5";
   pyproject = true;
@@ -19,7 +19,7 @@ buildPythonPackage rec {
     domain = "foss.heptapod.net";
     owner = "openpyxl";
     repo = "openpyxl";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-vp+TIWcHCAWlDaBcmC7w/kV7DZTZpa6463NusaJmqKo=";
   };
 
@@ -48,11 +48,11 @@ buildPythonPackage rec {
   meta = {
     description = "Python library to read/write Excel 2010 xlsx/xlsm files";
     homepage = "https://openpyxl.pages.heptapod.net/openpyxl/";
-    changelog = "https://foss.heptapod.net/openpyxl/openpyxl/-/blob/${version}/doc/changes.rst";
+    changelog = "https://foss.heptapod.net/openpyxl/openpyxl/-/blob/${finalAttrs.version}/doc/changes.rst";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       lihop
       colinxu2020
     ];
   };
-}
+})
