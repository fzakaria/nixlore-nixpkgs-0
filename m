From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3.pkgs.afdko: use fixed-point arguments
Date: Mon, 05 Jan 2026 09:35:20 +0000
Message-ID: <477090.patch.cff8b55464cd@nixpkgs.nixlore.dev>
In-Reply-To: <477090@nixpkgs.nixlore.dev>
References: <477090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477090/commits/cff8b55464cd9200f8fc8b8fd56af0d24e5aafc2
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/afdko/default.nix | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/afdko/default.nix b/pkgs/development/python-modules/afdko/default.nix
index e61bdbb2d1fd..c37a6a2988e5 100644
--- a/pkgs/development/python-modules/afdko/default.nix
+++ b/pkgs/development/python-modules/afdko/default.nix
@@ -1,8 +1,6 @@
 {
   lib,
   stdenv,
-  # Enables some expensive tests, useful for verifying an update
-  afdko,
   antlr4_13,
   booleanoperations,
   buildPythonPackage,
@@ -26,7 +24,7 @@
   ufoprocessor,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "afdko";
   version = "4.0.2";
   pyproject = true;
@@ -36,7 +34,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "adobe-type-tools";
     repo = "afdko";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256:0955dvbydifhgx9gswbf5drsmmghry7iyf6jwz6qczhj86clswcm";
   };
 
@@ -144,14 +142,14 @@ buildPythonPackage rec {
   ];
 
   passthru.tests = {
-    fullTestsuite = afdko.override { runAllTests = true; };
+    fullTestsuite = finalAttrs.finalPackage.override { runAllTests = true; };
   };
 
   meta = {
     description = "Adobe Font Development Kit for OpenType";
-    changelog = "https://github.com/adobe-type-tools/afdko/blob/${version}/NEWS.md";
+    changelog = "https://github.com/adobe-type-tools/afdko/blob/${finalAttrs.version}/NEWS.md";
     homepage = "https://adobe-type-tools.github.io/afdko";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ sternenseemann ];
   };
-}
+})
