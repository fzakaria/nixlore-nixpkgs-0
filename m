From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.ufo2ft: don't disable tests
Date: Mon, 07 Sep 2026 18:19:08 +0000
Message-ID: <560978.patch.3ad363037512@nixpkgs.nixlore.dev>
In-Reply-To: <560978@nixpkgs.nixlore.dev>
References: <560978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560978/commits/3ad363037512b09047af76bf0a27fac7bdda6194
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ufo2ft/default.nix | 12 ------------
 1 file changed, 12 deletions(-)

diff --git a/pkgs/development/python-modules/ufo2ft/default.nix b/pkgs/development/python-modules/ufo2ft/default.nix
index 22c330dc396e..0b38a303b8a1 100644
--- a/pkgs/development/python-modules/ufo2ft/default.nix
+++ b/pkgs/development/python-modules/ufo2ft/default.nix
@@ -53,18 +53,6 @@ buildPythonPackage (finalAttrs: {
   ++ finalAttrs.passthru.optional-dependencies.compreffor
   ++ finalAttrs.passthru.optional-dependencies.pathops;
 
-  disabledTests = [
-    # Do not depend on skia.
-    "test_removeOverlaps_CFF_pathops"
-    "test_removeOverlaps_pathops"
-    "test_custom_filters_as_argument"
-    "test_custom_filters_as_argument"
-    # Some integration tests fail
-    "test_compileVariableCFF2"
-    "test_compileVariableTTF"
-    "test_drop_glyph_names_variable"
-    "test_drop_glyph_names_variable"
-  ];
   optional-dependencies = {
     compreffor = [ compreffor ];
     cffsubr = [ ];
