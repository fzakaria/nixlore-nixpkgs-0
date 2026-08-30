From: "Matt McHenry" <github@matt.mchenryfamily.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] elm-land: patch for elm 0.19.2
Date: Sun, 30 Aug 2026 19:54:39 +0000
Message-ID: <558151.patch.c14aecc212b4@nixpkgs.nixlore.dev>
In-Reply-To: <558151@nixpkgs.nixlore.dev>
References: <558151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558151/commits/c14aecc212b4ca5177a68af26983d7a669135541
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

follows on to #541199
---
 pkgs/by-name/el/elm-land/package.nix | 26 +++++++++++++++++++++-----
 1 file changed, 21 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/el/elm-land/package.nix b/pkgs/by-name/el/elm-land/package.nix
index ee5de487db36..fcdbd0807b71 100644
--- a/pkgs/by-name/el/elm-land/package.nix
+++ b/pkgs/by-name/el/elm-land/package.nix
@@ -2,6 +2,7 @@
   lib,
   buildNpmPackage,
   fetchFromGitHub,
+  fetchpatch,
   elmPackages,
   versionCheckHook,
   writeShellScript,
@@ -10,20 +11,26 @@
   nixfmt,
 }:
 
-buildNpmPackage rec {
-  pname = "elm-land";
+let
   version = "0.20.1";
-
   src = fetchFromGitHub {
     owner = "elm-land";
     repo = "elm-land";
     rev = "v${version}";
     hash = "sha256-PFyiVTH2Cek377YZwaCmvDToQCaxWQvJrQkRhyNI2Wg=";
   };
+  cliSubdir = "projects/cli";
+
+in
+
+buildNpmPackage {
+  pname = "elm-land";
 
-  sourceRoot = "${src.name}/projects/cli";
+  inherit version src;
 
-  npmDepsHash = "sha256-Bg16s0tqEaUT+BbFMKuEtx32rmbZLIILp8Ra/dQGmUg=";
+  sourceRoot = "${src.name}/${cliSubdir}";
+
+  npmDepsHash = "sha256-yb/TEw8QdGigRzu2VHBvGBoUrbq06xU3igkOBfKBm+A=";
 
   npmRebuildFlags = [ "--ignore-scripts" ];
 
@@ -37,6 +44,15 @@ buildNpmPackage rec {
       ln -sf ${lib.getExe elmPackages.elm} node_modules/.bin/elm
     '';
 
+  patches = [
+    (fetchpatch {
+      # TODO change to elm-land/elm-land once discord PR pre-flight process is complete
+      url = "https://github.com/jerith666/elm-land/commit/f37535cd054323e3d05e0ff10bd1356f7a3ccd92.patch";
+      hash = "sha256-y20LNwPdZcJ/vPPwPBox4mw2pgxNZg5DYLEa7ErEXB4=";
+      relative = cliSubdir;
+    })
+  ];
+
   nativeInstallCheckInputs = [
     versionCheckHook
   ];
