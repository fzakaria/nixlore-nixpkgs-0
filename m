From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/16] python3Packages.roman-numerals: migrate to finalAttrs
Date: Sun, 18 Jan 2026 01:18:04 +0000
Message-ID: <481193.patch.12e3f3f5020e@nixpkgs.nixlore.dev>
In-Reply-To: <481193@nixpkgs.nixlore.dev>
References: <481193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481193/commits/12e3f3f5020ee5d85695cfd5baf4f061b8a78640
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/roman-numerals/default.nix          | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/roman-numerals/default.nix b/pkgs/development/python-modules/roman-numerals/default.nix
index ba261d9ca6fc..0360ef4b7909 100644
--- a/pkgs/development/python-modules/roman-numerals/default.nix
+++ b/pkgs/development/python-modules/roman-numerals/default.nix
@@ -6,7 +6,7 @@
   pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "roman-numerals";
   version = "4.1.0";
   pyproject = true;
@@ -14,11 +14,11 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "AA-Turner";
     repo = "roman-numerals";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-v+aPIcsggjRJ3l6Xfw97b3zcqpyWNY4XWy2+5aWyitY=";
   };
 
-  sourceRoot = "${src.name}/python";
+  sourceRoot = "${finalAttrs.src.name}/python";
 
   build-system = [ flit-core ];
 
@@ -29,8 +29,8 @@ buildPythonPackage rec {
   meta = {
     description = "Manipulate roman numerals";
     homepage = "https://github.com/AA-Turner/roman-numerals/";
-    changelog = "https://github.com/AA-Turner/roman-numerals/blob/${src.tag}/CHANGES.rst";
+    changelog = "https://github.com/AA-Turner/roman-numerals/blob/${finalAttrs.src.tag}/CHANGES.rst";
     license = lib.licenses.cc0;
     platforms = lib.platforms.all;
   };
-}
+})
