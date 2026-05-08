From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/39] asciidoc: switch to python3Packages set from python3.pkgs
Date: Fri, 08 May 2026 15:50:01 +0000
Message-ID: <518115.patch.7cde2ac23ad4@nixpkgs.nixlore.dev>
In-Reply-To: <518115@nixpkgs.nixlore.dev>
References: <518115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518115/commits/7cde2ac23ad43a6bd159d171404b752bb4b37184
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/as/asciidoc/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/as/asciidoc/package.nix b/pkgs/by-name/as/asciidoc/package.nix
index 5aee5a2d9108..1c005b696fd0 100644
--- a/pkgs/by-name/as/asciidoc/package.nix
+++ b/pkgs/by-name/as/asciidoc/package.nix
@@ -3,6 +3,7 @@
   lib,
   stdenv,
   python3,
+  python3Packages,
   fetchFromGitHub,
   autoreconfHook,
   installShellFiles,
@@ -56,7 +57,7 @@
 }:
 
 let
-  inherit (python3.pkgs)
+  inherit (python3Packages)
     pygments
     matplotlib
     numpy
@@ -140,7 +141,7 @@ let
   };
 
 in
-python3.pkgs.buildPythonApplication (finalAttrs: {
+python3Packages.buildPythonApplication (finalAttrs: {
   pname =
     "asciidoc"
     + lib.optionalString enableStandardFeatures "-full"
@@ -307,7 +308,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     installManPage doc/asciidoc.1 doc/a2x.1 doc/testasciidoc.1
   '';
 
-  nativeCheckInputs = with python3.pkgs; [
+  nativeCheckInputs = with python3Packages; [
     pytest
     pytest-mock
   ];
