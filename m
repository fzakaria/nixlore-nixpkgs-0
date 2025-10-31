From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] prefer-remote-fetch: use override instead of knowledge of build helper internals
Date: Fri, 31 Oct 2025 17:31:17 +0000
Message-ID: <457313.patch.8d2dad0e0b09@nixpkgs.nixlore.dev>
In-Reply-To: <457313@nixpkgs.nixlore.dev>
References: <457313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457313/commits/8d2dad0e0b09439e20332cb2b33f131de0fcc4f6
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Replaces #457086
---
 pkgs/build-support/binary-cache/default.nix   |  5 ++-
 pkgs/build-support/buildenv/default.nix       |  5 ++-
 .../dotnet/make-nuget-source/default.nix      |  5 ++-
 pkgs/build-support/fetchdocker/default.nix    |  5 ++-
 pkgs/build-support/fetchfossil/default.nix    |  6 ++--
 pkgs/build-support/fetchgit/default.nix       |  6 +++-
 pkgs/build-support/fetchgx/default.nix        |  7 ++--
 pkgs/build-support/fetchhg/default.nix        |  8 ++++-
 pkgs/build-support/fetchipfs/default.nix      | 10 +++++-
 .../fetchrepoproject/default.nix              |  5 ++-
 pkgs/build-support/fetchs3/default.nix        |  7 ++--
 pkgs/build-support/fetchsvn/default.nix       |  6 +++-
 .../prefer-remote-fetch/default.nix           | 32 ++++++++-----------
 13 files changed, 71 insertions(+), 36 deletions(-)

diff --git a/pkgs/build-support/binary-cache/default.nix b/pkgs/build-support/binary-cache/default.nix
index 0ef27887820a..c7825e03cc8d 100644
--- a/pkgs/build-support/binary-cache/default.nix
+++ b/pkgs/build-support/binary-cache/default.nix
@@ -7,6 +7,9 @@
   nix,
   xz,
   zstd,
+
+  # Used in `pkgs/build-support/prefer-remote-fetch/default.nix`
+  preferLocalBuild ? true,
 }:
 
 # This function is for creating a flat-file binary cache, i.e. the kind created by
@@ -34,7 +37,7 @@ stdenv.mkDerivation {
 
   exportReferencesGraph.closure = rootPaths;
 
-  preferLocalBuild = true;
+  inherit preferLocalBuild;
 
   nativeBuildInputs = [
     coreutils
diff --git a/pkgs/build-support/buildenv/default.nix b/pkgs/build-support/buildenv/default.nix
index dbeb2a629f20..b0f2785d9c94 100644
--- a/pkgs/build-support/buildenv/default.nix
+++ b/pkgs/build-support/buildenv/default.nix
@@ -7,6 +7,9 @@
   lib,
   replaceVars,
   writeClosure,
+
+  # Used in `pkgs/build-support/prefer-remote-fetch/default.nix`
+  preferLocalBuild ? true,
 }:
 
 let
@@ -104,10 +107,10 @@ lib.makeOverridable (
           postBuild
           nativeBuildInputs
           buildInputs
+          preferLocalBuild
           ;
         pkgs = builtins.toJSON chosenOutputs;
         extraPathsFrom = lib.optional includeClosures (writeClosure pathsForClosure);
-        preferLocalBuild = true;
         allowSubstitutes = false;
         # XXX: The size is somewhat arbitrary
         passAsFile = if builtins.stringLength pkgs >= 128 * 1024 then [ "pkgs" ] else [ ];
diff --git a/pkgs/build-support/dotnet/make-nuget-source/default.nix b/pkgs/build-support/dotnet/make-nuget-source/default.nix
index fe8814eeb2e2..f9027258d03c 100644
--- a/pkgs/build-support/dotnet/make-nuget-source/default.nix
+++ b/pkgs/build-support/dotnet/make-nuget-source/default.nix
@@ -2,6 +2,9 @@
   lib,
   python3,
   stdenvNoCC,
+
+  # Used in `pkgs/build-support/prefer-remote-fetch/default.nix`
+  preferLocalBuild ? true,
 }:
 
 {
@@ -14,7 +17,7 @@
 stdenvNoCC.mkDerivation (
   lib.recursiveUpdate
     {
-      inherit name;
+      inherit name preferLocalBuild;
 
       nativeBuildInputs = [ python3 ];
 
diff --git a/pkgs/build-support/fetchdocker/default.nix b/pkgs/build-support/fetchdocker/default.nix
index d851f982086d..74019d24df95 100644
--- a/pkgs/build-support/fetchdocker/default.nix
+++ b/pkgs/build-support/fetchdocker/default.nix
@@ -5,6 +5,9 @@
   bash,
   gnutar,
   writeText,
+
+  # Used in `pkgs/build-support/prefer-remote-fetch/default.nix`
+  preferLocalBuild ? true,
 }:
 let
   stripScheme = builtins.replaceStrings [ "https://" "http://" ] [ "" "" ];
@@ -59,13 +62,13 @@ in
 stdenv.mkDerivation {
   builder = ./fetchdocker-builder.sh;
   buildInputs = [ coreutils ];
-  preferLocalBuild = true;
 
   inherit
     name
     imageName
     repository
     tag
+    preferLocalBuild
     ;
   inherit
     bash
diff --git a/pkgs/build-support/fetchfossil/default.nix b/pkgs/build-support/fetchfossil/default.nix
index 9499841dd3ce..49c53394a06d 100644
--- a/pkgs/build-support/fetchfossil/default.nix
+++ b/pkgs/build-support/fetchfossil/default.nix
@@ -3,6 +3,9 @@
   lib,
   fossil,
   cacert,
+
+  # Used in `pkgs/build-support/prefer-remote-fetch/default.nix`
+  preferLocalBuild ? true,
 }:
 
 lib.fetchers.withNormalizedHash { } (
@@ -29,7 +32,6 @@ lib.fetchers.withNormalizedHash { } (
     inherit outputHash outputHashAlgo;
     outputHashMode = "recursive";
 
-    inherit url rev;
-    preferLocalBuild = true;
+    inherit url rev preferLocalBuild;
   }
 )
diff --git a/pkgs/build-support/fetchgit/default.nix b/pkgs/build-support/fetchgit/default.nix
index 4ffb998ee205..019bdd0f5aeb 100644
--- a/pkgs/build-support/fetchgit/default.nix
+++ b/pkgs/build-support/fetchgit/default.nix
@@ -6,9 +6,13 @@
   git,
   git-lfs,
   cacert,
+
+  # Used in `pkgs/build-support/prefer-remote-fetch/default.nix`
+  preferLocalBuild ? true,
 }:
 
 let
+  preferLocalBuildDefault = preferLocalBuild;
   urlToName =
     {
       url,
@@ -68,7 +72,7 @@ lib.makeOverridable (
           # Shell code executed after the file has been fetched
           # successfully. This can do things like check or transform the file.
           postFetch ? "",
-          preferLocalBuild ? true,
+          preferLocalBuild ? preferLocalBuildDefault,
           fetchLFS ? false,
           # Shell code to build a netrc file for BASIC auth
           netrcPhase ? null,
diff --git a/pkgs/build-support/fetchgx/default.nix b/pkgs/build-support/fetchgx/default.nix
index 49211c44949c..0e67027f8d46 100644
--- a/pkgs/build-support/fetchgx/default.nix
+++ b/pkgs/build-support/fetchgx/default.nix
@@ -5,6 +5,9 @@
   gx-go,
   go,
   cacert,
+
+  # Used in `pkgs/build-support/prefer-remote-fetch/default.nix`
+  preferLocalBuild ? true,
 }:
 
 lib.fetchers.withNormalizedHash { } (
@@ -17,7 +20,7 @@ lib.fetchers.withNormalizedHash { } (
 
   stdenvNoCC.mkDerivation {
     name = "${name}-gxdeps";
-    inherit src;
+    inherit src preferLocalBuild;
 
     nativeBuildInputs = [
       cacert
@@ -42,7 +45,5 @@ lib.fetchers.withNormalizedHash { } (
     installPhase = ''
       mv vendor $out
     '';
-
-    preferLocalBuild = true;
   }
 )
diff --git a/pkgs/build-support/fetchhg/default.nix b/pkgs/build-support/fetchhg/default.nix
index 7f4ed2ff3e8c..f288cd21d631 100644
--- a/pkgs/build-support/fetchhg/default.nix
+++ b/pkgs/build-support/fetchhg/default.nix
@@ -2,7 +2,13 @@
   lib,
   stdenvNoCC,
   mercurial,
+
+  # Used in `pkgs/build-support/prefer-remote-fetch/default.nix`
+  preferLocalBuild ? true,
 }:
+let
+  preferLocalBuildDefault = preferLocalBuild;
+in
 
 lib.extendMkDerivation {
   constructDrv = stdenvNoCC.mkDerivation;
@@ -16,7 +22,7 @@ lib.extendMkDerivation {
       sha256 ? null,
       hash ? null,
       fetchSubrepos ? false,
-      preferLocalBuild ? true,
+      preferLocalBuild ? preferLocalBuildDefault,
     }:
     # TODO: statically check if mercurial has https support if the url starts with https.
     {
diff --git a/pkgs/build-support/fetchipfs/default.nix b/pkgs/build-support/fetchipfs/default.nix
index 10da9cf0a099..6febad167835 100644
--- a/pkgs/build-support/fetchipfs/default.nix
+++ b/pkgs/build-support/fetchipfs/default.nix
@@ -2,7 +2,15 @@
   lib,
   stdenv,
   curl,
+
+  # Used in `pkgs/build-support/prefer-remote-fetch/default.nix`
+  preferLocalBuild ? true,
 }:
+
+let
+  preferLocalBuildDefault = preferLocalBuild;
+in
+
 lib.fetchers.withNormalizedHash
   {
     hashTypes = [
@@ -21,7 +29,7 @@ lib.fetchers.withNormalizedHash
       meta ? { },
       port ? "8080",
       postFetch ? "",
-      preferLocalBuild ? true,
+      preferLocalBuild ? preferLocalBuildDefault,
     }:
     stdenv.mkDerivation {
       name = ipfs;
diff --git a/pkgs/build-support/fetchrepoproject/default.nix b/pkgs/build-support/fetchrepoproject/default.nix
index 5f10c7eebf45..1015925ec48f 100644
--- a/pkgs/build-support/fetchrepoproject/default.nix
+++ b/pkgs/build-support/fetchrepoproject/default.nix
@@ -4,6 +4,9 @@
   gitRepo,
   cacert,
   copyPathsToStore,
+
+  # Used in `pkgs/build-support/prefer-remote-fetch/default.nix`
+  preferLocalBuild ? true,
 }:
 lib.fetchers.withNormalizedHash { } (
   {
@@ -58,6 +61,7 @@ lib.fetchers.withNormalizedHash { } (
     inherit
       cacert
       manifest
+      preferLocalBuild
       rev
       repoRepoURL
       repoRepoRev
@@ -67,7 +71,6 @@ lib.fetchers.withNormalizedHash { } (
     inherit outputHash outputHashAlgo;
     outputHashMode = "recursive";
 
-    preferLocalBuild = true;
     enableParallelBuilding = true;
 
     impureEnvVars = fetchers.proxyImpureEnvVars ++ [
diff --git a/pkgs/build-support/fetchs3/default.nix b/pkgs/build-support/fetchs3/default.nix
index 5bebbb4f1e88..3cbac807f01a 100644
--- a/pkgs/build-support/fetchs3/default.nix
+++ b/pkgs/build-support/fetchs3/default.nix
@@ -2,6 +2,9 @@
   lib,
   runCommand,
   awscli,
+
+  # Used in `pkgs/build-support/prefer-remote-fetch/default.nix`
+  preferLocalBuild ? true,
 }:
 lib.fetchers.withNormalizedHash { } (
   {
@@ -35,11 +38,9 @@ lib.fetchers.withNormalizedHash { } (
       {
         nativeBuildInputs = [ awscli ];
 
-        inherit outputHash outputHashAlgo;
+        inherit outputHash outputHashAlgo preferLocalBuild;
         outputHashMode = if recursiveHash then "recursive" else "flat";
 
-        preferLocalBuild = true;
-
         AWS_DEFAULT_REGION = region;
       }
       // credentialAttrs
diff --git a/pkgs/build-support/fetchsvn/default.nix b/pkgs/build-support/fetchsvn/default.nix
index 6f07626f69c1..fe000632bf26 100644
--- a/pkgs/build-support/fetchsvn/default.nix
+++ b/pkgs/build-support/fetchsvn/default.nix
@@ -7,9 +7,13 @@
   glibcLocales,
   sshSupport ? true,
   openssh ? null,
+
+  # Used in `pkgs/build-support/prefer-remote-fetch/default.nix`
+  preferLocalBuild ? true,
 }:
 
 let
+  preferLocalBuildDefault = preferLocalBuild;
   repoToName =
     url: rev:
     let
@@ -48,7 +52,7 @@ in
   hash ? "",
   ignoreExternals ? false,
   ignoreKeywords ? false,
-  preferLocalBuild ? true,
+  preferLocalBuild ? preferLocalBuildDefault,
 }:
 
 assert sshSupport -> openssh != null;
diff --git a/pkgs/build-support/prefer-remote-fetch/default.nix b/pkgs/build-support/prefer-remote-fetch/default.nix
index d686533f69e0..2c60551f45df 100644
--- a/pkgs/build-support/prefer-remote-fetch/default.nix
+++ b/pkgs/build-support/prefer-remote-fetch/default.nix
@@ -11,23 +11,17 @@
 # $ echo 'self: super: super.prefer-remote-fetch self super' > ~/.config/nixpkgs/overlays/prefer-remote-fetch.nix
 #
 self: super: {
-  binary-cache = args: super.binary-cache ({ preferLocalBuild = false; } // args);
-  buildenv = args: super.buildenv ({ preferLocalBuild = false; } // args);
-  fetchfossil = args: super.fetchfossil ({ preferLocalBuild = false; } // args);
-  fetchdocker = args: super.fetchdocker ({ preferLocalBuild = false; } // args);
-  fetchgit = args: super.fetchgit ({ preferLocalBuild = false; } // args);
-  fetchgx = args: super.fetchgx ({ preferLocalBuild = false; } // args);
-  fetchhg = args: super.fetchhg ({ preferLocalBuild = false; } // args);
-  fetchipfs = args: super.fetchipfs ({ preferLocalBuild = false; } // args);
-  fetchrepoproject = args: super.fetchrepoproject ({ preferLocalBuild = false; } // args);
-  fetchs3 = args: super.fetchs3 ({ preferLocalBuild = false; } // args);
-  fetchsvn = args: super.fetchsvn ({ preferLocalBuild = false; } // args);
-  fetchurl =
-    fpArgs:
-    super.fetchurl (
-      super.lib.extends (finalAttrs: args: { preferLocalBuild = args.preferLocalBuild or false; }) (
-        super.lib.toFunction fpArgs
-      )
-    );
-  mkNugetSource = args: super.mkNugetSource ({ preferLocalBuild = false; } // args);
+  binary-cache = super.binary-cache.override { preferLocalBuild = false; };
+  buildenv = super.buildenv.override { preferLocalBuild = false; };
+  fetchfossil = super.fetchfossil.override { preferLocalBuild = false; };
+  fetchdocker = super.fetchdocker.override { preferLocalBuild = false; };
+  fetchgit = super.fetchgit.override { preferLocalBuild = false; };
+  fetchgx = super.fetchgx.override { preferLocalBuild = false; };
+  fetchhg = super.fetchhg.override { preferLocalBuild = false; };
+  fetchipfs = super.fetchipfs.override { preferLocalBuild = false; };
+  fetchrepoproject = super.fetchrepoproject.override { preferLocalBuild = false; };
+  fetchs3 = super.fetchs3.override { preferLocalBuild = false; };
+  fetchsvn = super.fetchsvn.override { preferLocalBuild = false; };
+  fetchurl = super.fetchurl.override { preferLocalBuild = false; };
+  mkNugetSource = super.mkNugetSource.override { preferLocalBuild = false; };
 }
