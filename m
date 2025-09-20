From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] aspell: Refactor to be a bit better
Date: Sat, 20 Sep 2025 19:53:50 +0000
Message-ID: <444755.patch.d71787c5c79d@nixpkgs.nixlore.dev>
In-Reply-To: <444755@nixpkgs.nixlore.dev>
References: <444755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444755/commits/d71787c5c79d1921d78d5b5067e6e97d5cb727a8
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/as/aspell/clang.patch | 15 +++---
 pkgs/by-name/as/aspell/package.nix | 87 +++++++++++++++---------------
 2 files changed, 54 insertions(+), 48 deletions(-)

diff --git a/pkgs/by-name/as/aspell/clang.patch b/pkgs/by-name/as/aspell/clang.patch
index c4cfa426588c..763fa837f0fd 100644
--- a/pkgs/by-name/as/aspell/clang.patch
+++ b/pkgs/by-name/as/aspell/clang.patch
@@ -1,18 +1,21 @@
---- interfaces/cc/aspell.h	2013-10-13 20:29:33.000000000 +0200
-+++ interfaces/cc/aspell.h	2013-10-13 20:30:01.000000000 +0200
-@@ -237,6 +237,7 @@
- /******************************** errors ********************************/
+Allow clang to build aspell
+--- a/interfaces/cc/aspell.h
++++ b/interfaces/cc/aspell.h
+@@ -245,7 +245,7 @@ void delete_aspell_can_have_error(struct AspellCanHaveError * ths);
  
+ /******************************** errors ********************************/
  
+-
 +#ifndef __cplusplus
  extern const struct AspellErrorInfo * const aerror_other;
  extern const struct AspellErrorInfo * const aerror_operation_not_supported;
  extern const struct AspellErrorInfo * const   aerror_cant_copy;
-@@ -322,6 +323,7 @@
+@@ -331,7 +331,7 @@ extern const struct AspellErrorInfo * const   aerror_missing_magic;
  extern const struct AspellErrorInfo * const   aerror_bad_magic;
  extern const struct AspellErrorInfo * const aerror_expression;
  extern const struct AspellErrorInfo * const   aerror_invalid_expression;
+-
 +#endif
  
- 
  /******************************* speller *******************************/
+ 
diff --git a/pkgs/by-name/as/aspell/package.nix b/pkgs/by-name/as/aspell/package.nix
index 87f1fe703d31..8d0f02505ca1 100644
--- a/pkgs/by-name/as/aspell/package.nix
+++ b/pkgs/by-name/as/aspell/package.nix
@@ -4,66 +4,64 @@
   fetchpatch,
   fetchurl,
   fetchzip,
+  autoreconfHook,
   perl,
   ncurses,
 
   # for tests
-  aspell,
   glibc,
-  runCommand,
-
-  searchNixProfiles ? true,
+  testers,
 }:
-
 let
-
   # Source for u-deva.cmap and u-deva.cset: use the Marathi
   # dictionary like Debian does.
+  # https://sources.debian.org/patches/aspell/0.60.8.1-4/02_u-deva_common_data.diff/
   devaMapsSource = fetchzip {
     name = "aspell-u-deva";
-    url = "https://ftp.gnu.org/gnu/aspell/dict/mr/aspell6-mr-0.10-0.tar.bz2";
-    sha256 = "1v8cdl8x2j1d4vbvsq1xrqys69bbccd6mi03fywrhkrrljviyri1";
+    url = "mirror://gnu/gnu/aspell/dict/mr/aspell6-mr-0.10-0.tar.bz2";
+    hash = "sha256-IWYft6Q5T5i5dwPEahpjayWjPc49YL3XJi1I0RFtDO0=";
   };
-
 in
-
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "aspell";
   version = "0.60.8.1";
 
   src = fetchurl {
-    url = "mirror://gnu/aspell/aspell-${version}.tar.gz";
+    url = "mirror://gnu/gnu/aspell/aspell-${finalAttrs.version}.tar.gz";
     hash = "sha256-1toSs01C1Ff6YE5DWtSEp0su/80SD/QKzWuz+yiH0hs=";
   };
 
   patches = [
+    ./clang.patch
+
     # fix gcc-15 / clang-19 build. can remove on next update
     (fetchpatch {
       name = "fix-gcc-15-build.patch";
       url = "https://github.com/GNUAspell/aspell/commit/ee6cbb12ff36a1e6618d7388a78dd4e0a2b44041.patch";
       hash = "sha256-rW1FcfARdtT4wX+zGd2x/1K8zRp9JZhdR/zRd8RwPZA=";
     })
-  ]
-  ++ lib.optional searchNixProfiles ./data-dirs-from-nix-profiles.patch;
-
-  postPatch = ''
-    patch interfaces/cc/aspell.h < ${./clang.patch}
-  '';
+    # Search nix global paths for if dicts are installed
+    # globally
+    ./data-dirs-from-nix-profiles.patch
+  ];
 
-  nativeBuildInputs = [ perl ];
+  strictDeps = true;
+  nativeBuildInputs = [
+    autoreconfHook
+    perl
+  ];
   buildInputs = [
     ncurses
     perl
   ];
 
+  enableParallelBuilding = true;
   doCheck = true;
 
-  preConfigure = ''
-    configureFlagsArray=(
-      --enable-pkglibdir=$out/lib/aspell
-      --enable-pkgdatadir=$out/lib/aspell
-    );
-  '';
+  configureFlags = [
+    "--enable-pkglibdir=${placeholder "out"}/lib/aspell"
+    "--enable-pkgdatadir=${placeholder "out"}/lib/aspell"
+  ];
 
   # Include u-deva.cmap and u-deva.cset in the aspell package
   # to avoid conflict between 'mr' and 'hi' dictionaries as they
@@ -73,26 +71,31 @@ stdenv.mkDerivation rec {
   '';
 
   passthru.tests = {
-    uses-curses =
-      runCommand "aspell-curses"
-        {
-          buildInputs = [ glibc ];
-        }
-        ''
-          if ! ldd ${aspell}/bin/aspell | grep -q ${ncurses}
-          then
-            echo "Test failure: It does not look like aspell picked up the curses dependency."
-            exit 1
-          fi
-          touch $out
-        '';
+    uses-curses = testers.runCommand {
+      name = "aspell-curses";
+      buildInputs = [ glibc ];
+      script = ''
+        if ! ldd ${lib.getExe finalAttrs.finalPackage} | grep -q ${ncurses}
+        then
+          echo "Test failure: It does not look like aspell picked up the curses dependency."
+          exit 1
+        fi
+        touch $out
+      '';
+    };
   };
 
   meta = {
     description = "Spell checker for many languages";
     homepage = "http://aspell.net/";
-    license = lib.licenses.lgpl2Plus;
-    maintainers = [ ];
-    platforms = with lib.platforms; all;
+    changelog = "http://aspell.net/man-html/ChangeLog.html";
+    mainProgram = "aspell";
+    license = with lib.licenses; [
+      lgpl2Plus
+      gpl2Plus
+      bsd2
+    ];
+    maintainers = [ lib.maintainers.RossSmyth ];
+    platforms = lib.platforms.all;
   };
-}
+})
