From: "Richard Dinga" <dinga92@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] fsl-{base,armawrap,utils,znzlib,cprob,newnifti,miscmaths,newimage,meshclass,avwutils,bet2}: fix formatting
Date: Tue, 14 Apr 2026 13:46:11 +0000
Message-ID: <509978.patch.e7a2e5c42c7c@nixpkgs.nixlore.dev>
In-Reply-To: <509978@nixpkgs.nixlore.dev>
References: <509978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509978/commits/e7a2e5c42c7ca5ad50d657b0c7198a66cb45fd72
X-GitHub-Login: dinga92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/licenses.nix                          |  4 ----
 pkgs/by-name/fs/fsl-armawrap/package.nix  |  8 +++++++-
 pkgs/by-name/fs/fsl-avwutils/package.nix  |  3 +++
 pkgs/by-name/fs/fsl-base/package.nix      |  8 +++++++-
 pkgs/by-name/fs/fsl-bet2/package.nix      | 11 ++++++++++-
 pkgs/by-name/fs/fsl-cprob/package.nix     |  3 +++
 pkgs/by-name/fs/fsl-meshclass/package.nix |  3 +++
 pkgs/by-name/fs/fsl-miscmaths/package.nix |  3 +++
 pkgs/by-name/fs/fsl-newimage/package.nix  |  3 +++
 pkgs/by-name/fs/fsl-newnifti/package.nix  |  3 +++
 pkgs/by-name/fs/fsl-utils/package.nix     |  3 +++
 pkgs/by-name/fs/fsl-znzlib/package.nix    |  3 +++
 12 files changed, 48 insertions(+), 7 deletions(-)

diff --git a/lib/licenses.nix b/lib/licenses.nix
index 3c7d17b199ef..a1d46c8268fd 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -1615,10 +1615,6 @@ lib.mapAttrs mkLicense (
       spdxId = "ZPL-2.1";
       fullName = "Zope Public License 2.1";
     };
-<<<<<<< HEAD
-
-=======
->>>>>>> 4c0839763 (lib/licenses: add fmribSoftwareLibrary license)
   }
   // {
     # TODO: remove legacy aliases
diff --git a/pkgs/by-name/fs/fsl-armawrap/package.nix b/pkgs/by-name/fs/fsl-armawrap/package.nix
index 6c318d05b58a..70d84e2c7363 100644
--- a/pkgs/by-name/fs/fsl-armawrap/package.nix
+++ b/pkgs/by-name/fs/fsl-armawrap/package.nix
@@ -10,6 +10,9 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "fsl-armawrap";
   version = "0.7.0";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   src = fetchFromGitLab {
     domain = "git.fmrib.ox.ac.uk";
     owner = "fsl";
@@ -18,7 +21,10 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-I13c2WtwV4rT63T9iP6VkVQ5uw9i2Sh9sfL797xBw7Y=";
   };
 
-  buildInputs = [ fsl-base armadillo ];
+  buildInputs = [
+    fsl-base
+    armadillo
+  ];
 
   buildPhase = ''
     export FSLDIR=${fsl-base}
diff --git a/pkgs/by-name/fs/fsl-avwutils/package.nix b/pkgs/by-name/fs/fsl-avwutils/package.nix
index 25cf78c51710..df7b35a71d9b 100644
--- a/pkgs/by-name/fs/fsl-avwutils/package.nix
+++ b/pkgs/by-name/fs/fsl-avwutils/package.nix
@@ -19,6 +19,9 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "fsl-avwutils";
   version = "2209.6";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   src = fetchFromGitLab {
     domain = "git.fmrib.ox.ac.uk";
     owner = "fsl";
diff --git a/pkgs/by-name/fs/fsl-base/package.nix b/pkgs/by-name/fs/fsl-base/package.nix
index be268e5d0af8..75c42d3d0d6f 100644
--- a/pkgs/by-name/fs/fsl-base/package.nix
+++ b/pkgs/by-name/fs/fsl-base/package.nix
@@ -10,6 +10,9 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "fsl-base";
   version = "2604.1";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   src = fetchFromGitLab {
     domain = "git.fmrib.ox.ac.uk";
     owner = "fsl";
@@ -18,7 +21,10 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-fvElyS3udWurzpI3XZkFJUu4GFc6pJLA7h0KZfp9eJI=";
   };
 
-  buildInputs = [ tcl tk ];
+  buildInputs = [
+    tcl
+    tk
+  ];
 
   dontBuild = true;
 
diff --git a/pkgs/by-name/fs/fsl-bet2/package.nix b/pkgs/by-name/fs/fsl-bet2/package.nix
index c22d9fa6499c..6f913f8599a2 100644
--- a/pkgs/by-name/fs/fsl-bet2/package.nix
+++ b/pkgs/by-name/fs/fsl-bet2/package.nix
@@ -23,6 +23,9 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "fsl-bet2";
   version = "2111.9";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   src = fetchFromGitLab {
     domain = "git.fmrib.ox.ac.uk";
     owner = "fsl";
@@ -69,7 +72,13 @@ stdenv.mkDerivation (finalAttrs: {
     wrapProgram $out/bin/bet \
       --set-default FSLOUTPUTTYPE NIFTI_GZ \
       --set-default FSLDIR ${fsl-base} \
-      --prefix PATH : ${lib.makeBinPath [ fsl-avwutils bc python3Packages.fslpy ]} \
+      --prefix PATH : ${
+        lib.makeBinPath [
+          fsl-avwutils
+          bc
+          python3Packages.fslpy
+        ]
+      } \
       --prefix PATH : $out/bin
   '';
 
diff --git a/pkgs/by-name/fs/fsl-cprob/package.nix b/pkgs/by-name/fs/fsl-cprob/package.nix
index 11e666415d08..918db972022d 100644
--- a/pkgs/by-name/fs/fsl-cprob/package.nix
+++ b/pkgs/by-name/fs/fsl-cprob/package.nix
@@ -11,6 +11,9 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "fsl-cprob";
   version = "2111.0";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   src = fetchFromGitLab {
     domain = "git.fmrib.ox.ac.uk";
     owner = "fsl";
diff --git a/pkgs/by-name/fs/fsl-meshclass/package.nix b/pkgs/by-name/fs/fsl-meshclass/package.nix
index ee4600fba97f..286024f71c42 100644
--- a/pkgs/by-name/fs/fsl-meshclass/package.nix
+++ b/pkgs/by-name/fs/fsl-meshclass/package.nix
@@ -18,6 +18,9 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "fsl-meshclass";
   version = "2111.0";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   src = fetchFromGitLab {
     domain = "git.fmrib.ox.ac.uk";
     owner = "fsl";
diff --git a/pkgs/by-name/fs/fsl-miscmaths/package.nix b/pkgs/by-name/fs/fsl-miscmaths/package.nix
index f00777a504aa..f30c2dce8d02 100644
--- a/pkgs/by-name/fs/fsl-miscmaths/package.nix
+++ b/pkgs/by-name/fs/fsl-miscmaths/package.nix
@@ -16,6 +16,9 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "fsl-miscmaths";
   version = "2412.6";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   src = fetchFromGitLab {
     domain = "git.fmrib.ox.ac.uk";
     owner = "fsl";
diff --git a/pkgs/by-name/fs/fsl-newimage/package.nix b/pkgs/by-name/fs/fsl-newimage/package.nix
index 25f0f42957b9..796f60d6ee78 100644
--- a/pkgs/by-name/fs/fsl-newimage/package.nix
+++ b/pkgs/by-name/fs/fsl-newimage/package.nix
@@ -17,6 +17,9 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "fsl-newimage";
   version = "2601.0";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   src = fetchFromGitLab {
     domain = "git.fmrib.ox.ac.uk";
     owner = "fsl";
diff --git a/pkgs/by-name/fs/fsl-newnifti/package.nix b/pkgs/by-name/fs/fsl-newnifti/package.nix
index b613eaeda4c6..11d228ccd878 100644
--- a/pkgs/by-name/fs/fsl-newnifti/package.nix
+++ b/pkgs/by-name/fs/fsl-newnifti/package.nix
@@ -13,6 +13,9 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "fsl-newnifti";
   version = "5.0.0";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   src = fetchFromGitLab {
     domain = "git.fmrib.ox.ac.uk";
     owner = "fsl";
diff --git a/pkgs/by-name/fs/fsl-utils/package.nix b/pkgs/by-name/fs/fsl-utils/package.nix
index 6be6f0dc21af..46a11b451606 100644
--- a/pkgs/by-name/fs/fsl-utils/package.nix
+++ b/pkgs/by-name/fs/fsl-utils/package.nix
@@ -13,6 +13,9 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "fsl-utils";
   version = "2412.6";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   src = fetchFromGitLab {
     domain = "git.fmrib.ox.ac.uk";
     owner = "fsl";
diff --git a/pkgs/by-name/fs/fsl-znzlib/package.nix b/pkgs/by-name/fs/fsl-znzlib/package.nix
index 31d472b30114..4932d650d98c 100644
--- a/pkgs/by-name/fs/fsl-znzlib/package.nix
+++ b/pkgs/by-name/fs/fsl-znzlib/package.nix
@@ -15,6 +15,9 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "fsl-znzlib";
   version = "2511.3";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   src = fetchFromGitLab {
     domain = "git.fmrib.ox.ac.uk";
     owner = "fsl";
