From: =?utf-8?b?zrt4Lng=?= <44802527+corps-fini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] texinfo: add Archive::Zip
Date: Thu, 29 Jan 2026 17:23:16 +0000
Message-ID: <485091.patch.4a711479e0c6@nixpkgs.nixlore.dev>
In-Reply-To: <485091@nixpkgs.nixlore.dev>
References: <485091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485091/commits/4a711479e0c63820425b01dbb1fb8d9c1413089f
X-GitHub-Login: corps-fini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/tools/misc/texinfo/common.nix | 43 +++++++++++++------
 .../tools/misc/texinfo/packages.nix           |  6 +++
 pkgs/top-level/all-packages.nix               |  1 +
 3 files changed, 38 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/tools/misc/texinfo/common.nix b/pkgs/development/tools/misc/texinfo/common.nix
index 7b406eb8bf00..2991a06a0d50 100644
--- a/pkgs/development/tools/misc/texinfo/common.nix
+++ b/pkgs/development/tools/misc/texinfo/common.nix
@@ -4,8 +4,10 @@
   buildPackages,
   fetchurl,
   perl,
+  perlPackages,
   libintl,
   bashNonInteractive,
+  makeWrapper,
   updateAutotoolsGnuConfigScriptsHook,
   gawk,
   freebsd,
@@ -14,6 +16,7 @@
 
   # we are a dependency of gcc, this simplifies bootstrapping
   interactive ? false,
+  full ? false,
   ncurses,
   procps,
   meta,
@@ -43,9 +46,14 @@ let
     ;
   crossBuildTools = stdenv.hostPlatform != stdenv.buildPlatform;
 in
-
 stdenv.mkDerivation {
-  pname = "texinfo${optionalString interactive "-interactive"}";
+  pname =
+    if full then
+      "texinfo-full"
+    else if interactive then
+      "texinfo-interactive"
+    else
+      "texinfo";
   inherit version;
 
   src = fetchurl {
@@ -97,7 +105,8 @@ stdenv.mkDerivation {
     perl
   ];
 
-  nativeBuildInputs = [ updateAutotoolsGnuConfigScriptsHook ];
+  nativeBuildInputs = [ updateAutotoolsGnuConfigScriptsHook ] ++ optional full makeWrapper;
+
   buildInputs = [
     bashNonInteractive
     libintl
@@ -106,7 +115,7 @@ stdenv.mkDerivation {
     libiconv
     gawk
   ]
-  ++ optional interactive ncurses;
+  ++ optional (interactive || full) ncurses;
 
   configureFlags = [
     "PERL=${buildPackages.perl}/bin/perl"
@@ -132,14 +141,24 @@ stdenv.mkDerivation {
   nativeCheckInputs = [ procps ] ++ optionals stdenv.buildPlatform.isFreeBSD [ freebsd.locale ];
   checkInputs = optionals (lib.versionAtLeast version "7.2") [ glibcLocales ];
 
-  doCheck = interactive && !stdenv.hostPlatform.isDarwin && !stdenv.hostPlatform.isSunOS; # flaky
-
-  postFixup = optionalString crossBuildTools ''
-    for f in "$out"/bin/{pod2texi,texi2any}; do
-      substituteInPlace "$f" \
-        --replace-fail ${buildPackages.perl}/bin/perl ${perl}/bin/perl
-    done
-  '';
+  doCheck = (interactive || full) && !stdenv.hostPlatform.isDarwin && !stdenv.hostPlatform.isSunOS; # flaky
+
+  postFixup =
+    optionalString crossBuildTools ''
+      for f in "$out"/bin/{pod2texi,texi2any}; do
+        substituteInPlace "$f" \
+          --replace-fail ${buildPackages.perl}/bin/perl ${perl}/bin/perl
+      done
+    ''
+    +
+      # Wrap with perl dependenciesG
+      # https://wiki.nixos.org/wiki/Perl#Wrappers_for_installed_programs.
+      optionalString full ''
+        for f in "$out"/bin/{pod2texi,texi2any}; do
+          wrapProgram "$f" \
+            --prefix PERL5LIB : "${with perlPackages; makePerlPath [ ArchiveZip ]}"
+        done
+      '';
 
   __structuredAttrs = true;
 
diff --git a/pkgs/development/tools/misc/texinfo/packages.nix b/pkgs/development/tools/misc/texinfo/packages.nix
index 5208d62ffb71..b4e4a484f230 100644
--- a/pkgs/development/tools/misc/texinfo/packages.nix
+++ b/pkgs/development/tools/misc/texinfo/packages.nix
@@ -5,8 +5,10 @@
   callPackage,
   fetchurl,
   perl,
+  perlPackages,
   libintl,
   bashNonInteractive,
+  makeWrapper,
   updateAutotoolsGnuConfigScriptsHook,
   gawk,
   freebsd,
@@ -14,6 +16,7 @@
 
   # we are a dependency of gcc, this simplifies bootstrapping
   interactive ? false,
+  full ? false,
   ncurses,
   procps,
 }:
@@ -49,9 +52,11 @@ let
       lib
       stdenv
       buildPackages
+      makeWrapper
       updateAutotoolsGnuConfigScriptsHook
       fetchurl
       perl
+      perlPackages
       libintl
       libiconv
       bashNonInteractive
@@ -61,6 +66,7 @@ let
       procps
       meta
       interactive
+      full
       ;
   };
 in
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2cbb5f47c8e7..19c8e13b99c9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5279,6 +5279,7 @@ with pkgs;
     ;
   texinfo = texinfo7;
   texinfoInteractive = texinfo.override { interactive = true; };
+  texinfoFull = texinfo.override { full = true; };
 
   tflint-plugins = recurseIntoAttrs (callPackage ../development/tools/analysis/tflint-plugins { });
 
