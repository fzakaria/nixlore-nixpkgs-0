From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gforth: drop
Date: Sun, 25 Oct 2026 14:18:56 +0000
Message-ID: <578815.patch.2aa55afe8dd0@nixpkgs.nixlore.dev>
In-Reply-To: <578815@nixpkgs.nixlore.dev>
References: <578815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578815/commits/2aa55afe8dd029af7dc6b27ce1d09623379af099
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Keeps using the pcre library we plan to remove for 26.11.
---
 pkgs/by-name/gf/gforth/boot-forth.nix         |  34 ------
 .../by-name/gf/gforth/function-pointers.patch |  26 -----
 pkgs/by-name/gf/gforth/package.nix            | 104 ------------------
 pkgs/by-name/gf/gforth/swig.nix               |  23 ----
 .../gf/gforth/use-nproc-instead-of-fhs.patch  |  16 ---
 pkgs/top-level/aliases.nix                    |   1 +
 6 files changed, 1 insertion(+), 203 deletions(-)
 delete mode 100644 pkgs/by-name/gf/gforth/boot-forth.nix
 delete mode 100644 pkgs/by-name/gf/gforth/function-pointers.patch
 delete mode 100644 pkgs/by-name/gf/gforth/package.nix
 delete mode 100644 pkgs/by-name/gf/gforth/swig.nix
 delete mode 100644 pkgs/by-name/gf/gforth/use-nproc-instead-of-fhs.patch

diff --git a/pkgs/by-name/gf/gforth/boot-forth.nix b/pkgs/by-name/gf/gforth/boot-forth.nix
deleted file mode 100644
index 5451e7d56382..000000000000
--- a/pkgs/by-name/gf/gforth/boot-forth.nix
+++ /dev/null
@@ -1,34 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  m4,
-}:
-
-let
-  version = "0.7.3";
-in
-stdenv.mkDerivation {
-  pname = "gforth-boot";
-  inherit version;
-  src = fetchurl {
-    url = "https://ftp.gnu.org/gnu/gforth/gforth-${version}.tar.gz";
-    sha256 = "1c1bahc9ypmca8rv2dijiqbangm1d9av286904yw48ph7ciz4qig";
-  };
-
-  patches = [
-    # Newer GCC rejects casting between function pointers omitting parameters
-    ./function-pointers.patch
-  ];
-
-  buildInputs = [ m4 ];
-
-  configureFlags = lib.optionals stdenv.hostPlatform.isDarwin [ "--build=x86_64-apple-darwin" ];
-
-  meta = {
-    description = "Forth implementation of the GNU project (outdated version used to bootstrap)";
-    homepage = "https://www.gnu.org/software/gforth/";
-    license = lib.licenses.gpl3Plus;
-    platforms = lib.platforms.all;
-  };
-}
diff --git a/pkgs/by-name/gf/gforth/function-pointers.patch b/pkgs/by-name/gf/gforth/function-pointers.patch
deleted file mode 100644
index 77311c0514f8..000000000000
--- a/pkgs/by-name/gf/gforth/function-pointers.patch
+++ /dev/null
@@ -1,26 +0,0 @@
-diff --git a/engine/signals.c b/engine/signals.c
-index b522f19..7f89bcd 100644
---- a/engine/signals.c
-+++ b/engine/signals.c
-@@ -399,7 +399,7 @@ void install_signal_handlers(void)
- #endif
-   };
-   int i;
--  void (*throw_handler)() = die_on_signal ? graceful_exit : signal_throw;
-+  void (*throw_handler)(int) = die_on_signal ? graceful_exit : signal_throw;
- #ifdef SIGSTKSZ 
-   stack_t sigstack;
-   int sas_retval=-1;
-diff --git a/engine/support.c b/engine/support.c
-index 021fa22..069c32f 100644
---- a/engine/support.c
-+++ b/engine/support.c
-@@ -79,7 +79,7 @@ char *tilde_cstr(Char *from, UCell size, int clear)
- {
-   char *s1,*s2;
-   int s1_len, s2_len;
--  struct passwd *getpwnam (), *user_entry;
-+  struct passwd *getpwnam (const char *), *user_entry;
- 
-   if (size<1 || from[0]!='~')
-     return cstr(from, size, clear);
diff --git a/pkgs/by-name/gf/gforth/package.nix b/pkgs/by-name/gf/gforth/package.nix
deleted file mode 100644
index a00552bf28fe..000000000000
--- a/pkgs/by-name/gf/gforth/package.nix
+++ /dev/null
@@ -1,104 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  buildPackages,
-  autoreconfHook,
-  gitUpdater,
-  texinfo,
-  libffi,
-  writableTmpDirAsHomeHook,
-}:
-
-let
-  swig = buildPackages.callPackage ./swig.nix { };
-  bootForth = buildPackages.callPackage ./boot-forth.nix { };
-  lispDir = "${placeholder "out"}/share/emacs/site-lisp";
-in
-stdenv.mkDerivation (finalAttrs: {
-  pname = "gforth";
-  version = "0.7.9_20260729";
-
-  src = fetchFromGitHub {
-    owner = "forthy42";
-    repo = "gforth";
-    rev = finalAttrs.version;
-    hash = "sha256-yI1cXsz5k5Uv1mEI9zXNkmag2EOUDJgeuYzwD8Ht6p8=";
-  };
-
-  patches = [ ./use-nproc-instead-of-fhs.patch ];
-
-  nativeBuildInputs = [
-    writableTmpDirAsHomeHook
-    autoreconfHook
-    texinfo
-    swig
-  ]
-  ++ (
-    if (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) then
-      [ buildPackages.gforth ]
-    else
-      [ bootForth ]
-  );
-
-  buildInputs = [
-    libffi
-  ];
-
-  passthru = { inherit bootForth; };
-
-  configureFlags = [
-    "--with-lispdir=${lispDir}"
-  ]
-  ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64) [
-    "--build=x86_64-apple-darwin"
-  ]
-  ++ lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
-    # Tries to run ./engine/gforth-ll
-    "--without-check"
-    # Use build-platform CC for helper programs that must run during build
-    "HOSTCC=${buildPackages.stdenv.cc}/bin/cc"
-    # Tell gforth's libcc where to find the cross compiler
-    "CROSS_PREFIX=${stdenv.hostPlatform.config}-"
-  ];
-
-  env = lib.optionalAttrs (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) {
-    # Tell gforth's libcc to prefix compiler commands with the cross-compilation target
-    CROSS_PREFIX = "${stdenv.hostPlatform.config}-";
-  };
-
-  makeFlags = lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform) [
-    "DITCENGINE=${buildPackages.gforth}/bin/gforth-ditc"
-    "GFORTH=${buildPackages.gforth}/bin/gforth"
-    "ENGINE=${buildPackages.gforth}/bin/gforth" # for ./preforth
-  ];
-
-  preConfigure = ''
-    mkdir -p ${lispDir}
-  '';
-
-  postConfigure = lib.optionalString (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
-    # Put the project-local (cross-aware) libtool first in PATH
-    mkdir -p .cross-bin
-    ln -sf "$PWD/libtool" .cross-bin/libtool
-    ln -sf "$PWD/libtool" ".cross-bin/${stdenv.hostPlatform.config}-libtool"
-    export PATH="$PWD/.cross-bin:$PATH"
-    # Remove 'check' from the default 'all' target (can't run cross binaries)
-    sed -i 's/^\(all:.*\) check/\1/' Makefile
-  '';
-
-  passthru.updateScript = gitUpdater { };
-
-  meta = {
-    description = "Forth implementation of the GNU project";
-    homepage = "https://www.gnu.org/software/gforth";
-    downloadPage = "https://github.com/forthy42/gforth";
-    license = lib.licenses.gpl3Plus;
-    # segfault when running ./gforthmi on aarch64 darwin
-    # The last successful Darwin Hydra build was in 2023
-    broken = stdenv.hostPlatform.isDarwin;
-    platforms = lib.platforms.all;
-    mainProgram = "gforth";
-    maintainers = with lib.maintainers; [ rafaelrc ];
-  };
-})
diff --git a/pkgs/by-name/gf/gforth/swig.nix b/pkgs/by-name/gf/gforth/swig.nix
deleted file mode 100644
index 0e5eef7276e0..000000000000
--- a/pkgs/by-name/gf/gforth/swig.nix
+++ /dev/null
@@ -1,23 +0,0 @@
-{
-  swig,
-  pcre,
-  fetchFromGitHub,
-}:
-
-## for updating to SWIG 4, see
-## https://github.com/GeraldWodni/swig/pull/6
-(swig.overrideAttrs (old: {
-  version = "3.0.9-forth";
-
-  src = fetchFromGitHub {
-    owner = "GeraldWodni";
-    repo = "swig";
-    rev = "d9a1e4f88bdc6f8829438902aebeeea2ce5d2eee";
-    sha256 = "sha256-ell63rIfnmFsUhyQl7OzP3kiVYUfPCDhrTFaw2KIEPQ=";
-  };
-
-  configureFlags = old.configureFlags ++ [ "--with-forth=yes" ];
-
-  env.PCRE_CONFIG = "${pcre.dev}/bin/pcre-config";
-})).override
-  { pcre2 = pcre; }
diff --git a/pkgs/by-name/gf/gforth/use-nproc-instead-of-fhs.patch b/pkgs/by-name/gf/gforth/use-nproc-instead-of-fhs.patch
deleted file mode 100644
index b4dec2626a54..000000000000
--- a/pkgs/by-name/gf/gforth/use-nproc-instead-of-fhs.patch
+++ /dev/null
@@ -1,16 +0,0 @@
-diff --git i/cilk.fs w/cilk.fs
-index 9c675d06..df858f3d 100644
---- i/cilk.fs
-+++ w/cilk.fs
-@@ -25,9 +25,8 @@ e? os-type 2dup s" darwin" string-prefix? -rot s" openbsd" string-prefix? or [IF
-     s>number drop
-     r> free throw
- [ELSE] e? os-type s" linux" search nip nip [IF]
--	s" /sys/devices/system/cpu/present" slurp-file over >r
--	#lf -scan '-' $split 2nip
--	s>number drop 1+
-+	s" nproc" r/o open-pipe throw slurp-fid over >r
-+	s>number drop
- 	r> free throw
-     [ELSE]
- 	1 \ we don't know
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 5d19cfefa260..7cc9edddd42b 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1032,6 +1032,7 @@ mapAliases {
   gexiv2 = throw "'gexiv2' attribute has been removed from nixpkgs. Use a 'gexiv2_*' attribute with an explicit ABI version instead."; # Added 2026-09-04
   gfie = throw "'gfie' has been removed as it depended on EOL qt5 webengine"; # Added 2026-04-17
   gfn-electron = throw "gfn-electron has been removed from Nixpkgs as it's abandoned upstream"; # Added 2025-11-05
+  gforth = throw "'gforth' has been removed due to a reliance on pcre via swig override."; # Added 2026-10-25
   gfortran9 = throw "gfortran9 has been removed from Nixpkgs, as it is unmaintained and obsolete"; # Added 2025-08-08
   gfortran10 = throw "gfortran10 has been removed from Nixpkgs, as it is unmaintained and obsolete"; # Added 2025-08-08
   gfortran11 = throw "gfortran11 has been removed from Nixpkgs, as it is unmaintained and obsolete"; # Added 2025-08-08
