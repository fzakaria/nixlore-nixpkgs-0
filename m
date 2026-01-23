From: "Vinayak Goyal" <vinayakankugoyal@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pdf-parser: switch to stdenv.mkDerivation
Date: Fri, 23 Jan 2026 02:40:40 +0000
Message-ID: <482903.patch.369a0db6a044@nixpkgs.nixlore.dev>
In-Reply-To: <482903@nixpkgs.nixlore.dev>
References: <482903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482903/commits/369a0db6a044e36feaf0a0d9067d83c3ee613b45
X-GitHub-Login: vinayakankugoyal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Refactored the package to use stdenv.mkDerivation instead of
  buildPythonApplication. This prevents the Python interpreter from
  being propagated into the consumer's environment (e.g., in a devShell),
  which was causing unexpected Python version overrides.

Fixes #477525
---
 pkgs/by-name/pd/pdf-parser/package.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/pd/pdf-parser/package.nix b/pkgs/by-name/pd/pdf-parser/package.nix
index 1625f8e53f32..2c6f4f480151 100644
--- a/pkgs/by-name/pd/pdf-parser/package.nix
+++ b/pkgs/by-name/pd/pdf-parser/package.nix
@@ -1,14 +1,14 @@
 {
   lib,
-  python3Packages,
+  stdenv,
   fetchzip,
+  python3,
   writeScript,
 }:
 
-python3Packages.buildPythonApplication rec {
+stdenv.mkDerivation rec {
   pname = "pdf-parser";
   version = "0.7.10";
-  pyproject = false;
 
   src = fetchzip {
     url = "https://didierstevens.com/files/software/pdf-parser_V${
@@ -17,6 +17,8 @@ python3Packages.buildPythonApplication rec {
     hash = "sha256-RhgEGue3RcALjLXKOnnXyx/0subXHNuXfDg8hbO3VDg=";
   };
 
+  buildInputs = [ python3 ];
+
   postPatch = ''
     # quote regular expressions correctly
     substituteInPlace pdf-parser.py \
@@ -34,7 +36,7 @@ python3Packages.buildPythonApplication rec {
 
   preFixup = ''
     substituteInPlace $out/bin/pdf-parser.py \
-      --replace-fail '/usr/bin/python' '${python3Packages.python}/bin/python'
+      --replace-fail '/usr/bin/python' '${python3}/bin/python'
   '';
 
   passthru.updateScript = writeScript "update-pdf-parser" ''
