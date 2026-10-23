From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.amaranth: relax pyvcd dep
Date: Fri, 23 Oct 2026 11:42:29 +0000
Message-ID: <577811.patch.c5a135b69872@nixpkgs.nixlore.dev>
In-Reply-To: <577811@nixpkgs.nixlore.dev>
References: <577811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577811/commits/c5a135b69872751b0d9e0498f83644e4187ec5c0
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

use finalAttrs

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 .../development/python-modules/amaranth/default.nix | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/amaranth/default.nix b/pkgs/development/python-modules/amaranth/default.nix
index 8b0eb6550eb9..edf7897d2fb9 100644
--- a/pkgs/development/python-modules/amaranth/default.nix
+++ b/pkgs/development/python-modules/amaranth/default.nix
@@ -15,7 +15,7 @@
   yosys,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "amaranth";
   version = "0.5.10";
   pyproject = true;
@@ -23,7 +23,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "amaranth-lang";
     repo = "amaranth";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-AJmZBDMTGAq2i6xWpFoLjijJ+nycgJvTdNDrudjd/v0=";
   };
 
@@ -64,10 +64,15 @@ buildPythonPackage rec {
     "tests/test_lib_fifo.py"
   ];
 
+  pythonRelaxDeps = [
+    # pyvcd<0.5,>=0.2.2 not satisfied by version 0.5.0
+    "pyvcd"
+  ];
+
   meta = {
     description = "Modern hardware definition language and toolchain based on Python";
     homepage = "https://amaranth-lang.org/docs/amaranth";
-    changelog = "https://github.com/amaranth-lang/amaranth/blob/${src.tag}/docs/changes.rst";
+    changelog = "https://github.com/amaranth-lang/amaranth/blob/${finalAttrs.src.tag}/docs/changes.rst";
     license = lib.licenses.bsd2;
     maintainers = with lib.maintainers; [
       thoughtpolice
@@ -75,4 +80,4 @@ buildPythonPackage rec {
     ];
     mainProgram = "amaranth-rpc";
   };
-}
+})
