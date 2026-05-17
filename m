From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 008/100] python3Packages.setuptools: 80.10.1 -> 82.0.1
Date: Sun, 17 May 2026 21:10:10 +0000
Message-ID: <521373.patch.a0d82aa87667@nixpkgs.nixlore.dev>
In-Reply-To: <521373@nixpkgs.nixlore.dev>
References: <521373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521373/commits/a0d82aa87667d55a44560f9f8e5e20d0660bf32e
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://setuptools.pypa.io/en/stable/history.html#v82-0-1
---
 .../python-modules/setuptools/default.nix          | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/setuptools/default.nix b/pkgs/development/python-modules/setuptools/default.nix
index 657d23f35073..7daa5062fbb8 100644
--- a/pkgs/development/python-modules/setuptools/default.nix
+++ b/pkgs/development/python-modules/setuptools/default.nix
@@ -7,16 +7,16 @@
   python,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "setuptools";
-  version = "80.10.1";
+  version = "82.0.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pypa";
     repo = "setuptools";
-    tag = "v${version}";
-    hash = "sha256-s/gfJc3yxvCE6cjP03vtIZqNFmoZKR3d7+4gTPk1hQg=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-M4fB+R4UNla2VlcWNhfDLvExQMpjLkPkgVsU4vg6ImU=";
   };
 
   patches = [
@@ -29,7 +29,7 @@ buildPythonPackage rec {
 
     # Substitute version for reproducible builds
     substituteInPlace setuptools/version.py \
-      --replace-fail '@version@' '${version}'
+      --replace-fail '@version@' '${finalAttrs.version}'
   '';
 
   preBuild = lib.optionalString (!stdenv.hostPlatform.isWindows) ''
@@ -47,10 +47,10 @@ buildPythonPackage rec {
     description = "Utilities to facilitate the installation of Python packages";
     homepage = "https://github.com/pypa/setuptools";
     changelog = "https://setuptools.pypa.io/en/stable/history.html#v${
-      lib.replaceStrings [ "." ] [ "-" ] version
+      lib.replaceString "." "-" finalAttrs.version
     }";
     license = with lib.licenses; [ mit ];
     platforms = python.meta.platforms;
     teams = [ lib.teams.python ];
   };
-}
+})
