From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/48] python3Packages.pyelftools: enable structuredAttrs, use finalAttrs
Date: Mon, 27 Jul 2026 10:42:32 +0000
Message-ID: <546248.patch.8f2a97731f43@nixpkgs.nixlore.dev>
In-Reply-To: <546248@nixpkgs.nixlore.dev>
References: <546248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546248/commits/8f2a97731f434f868dd7cf20b5990c0f9203d890
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyelftools/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pyelftools/default.nix b/pkgs/development/python-modules/pyelftools/default.nix
index e37e87140255..0f678f306f55 100644
--- a/pkgs/development/python-modules/pyelftools/default.nix
+++ b/pkgs/development/python-modules/pyelftools/default.nix
@@ -7,7 +7,7 @@
   setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "pyelftools";
   version = "0.32";
   pyproject = true;
@@ -15,7 +15,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "eliben";
     repo = "pyelftools";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-58Twjf7ECOPynQ5KPCTDQWdD3nb7ADJZISozWGRGoXM=";
   };
 
@@ -32,10 +32,12 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "elftools" ];
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Python library for analyzing ELF files and DWARF debugging information";
     homepage = "https://github.com/eliben/pyelftools";
-    changelog = "https://github.com/eliben/pyelftools/blob/v${version}/CHANGES";
+    changelog = "https://github.com/eliben/pyelftools/blob/${finalAttrs.src.tag}/CHANGES";
     license = with lib.licenses; [
       # Public domain with Unlicense waiver.
       unlicense
@@ -49,4 +51,4 @@ buildPythonPackage rec {
     ];
     mainProgram = "readelf.py";
   };
-}
+})
