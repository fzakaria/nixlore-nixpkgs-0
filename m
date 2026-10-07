From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 033/100] python3Packages.glyphsets: migrate to finalAttrs
Date: Wed, 07 Oct 2026 18:12:28 +0000
Message-ID: <571450.patch.67364b02cca3@nixpkgs.nixlore.dev>
In-Reply-To: <571450@nixpkgs.nixlore.dev>
References: <571450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571450/commits/67364b02cca375888a0c97352c1cdf2c21ff2f14
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/glyphsets/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/glyphsets/default.nix b/pkgs/development/python-modules/glyphsets/default.nix
index 448a3481c048..5150e1aaadc2 100644
--- a/pkgs/development/python-modules/glyphsets/default.nix
+++ b/pkgs/development/python-modules/glyphsets/default.nix
@@ -16,13 +16,13 @@
   youseedee,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "glyphsets";
   version = "1.1.3";
   pyproject = true;
 
   src = fetchPypi {
-    inherit pname version;
+    inherit (finalAttrs) pname version;
     hash = "sha256-YJ5hNq2QgIgQFnMJ+yJGOzsLRpUabSqJttVEWsRDBaQ=";
   };
 
@@ -66,9 +66,9 @@ buildPythonPackage rec {
   meta = {
     description = "Google Fonts glyph set metadata";
     homepage = "https://github.com/googlefonts/glyphsets";
-    changelog = "https://github.com/googlefonts/glyphsets/blob/v${version}/CHANGELOG.md";
+    changelog = "https://github.com/googlefonts/glyphsets/blob/v${finalAttrs.version}/CHANGELOG.md";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ danc86 ];
     mainProgram = "glyphsets";
   };
-}
+})
