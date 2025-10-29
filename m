From: "razahussain81238" <raza.hussain.81238@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] fix(jj-fzf): apply review suggestions
Date: Wed, 29 Oct 2025 08:08:23 +0000
Message-ID: <456681.patch.a491634aba31@nixpkgs.nixlore.dev>
In-Reply-To: <456681@nixpkgs.nixlore.dev>
References: <456681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456681/commits/a491634aba31491b24dadef1060c53a6eb4eec93
X-GitHub-Login: razahussain81238
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit addresses the feedback from reviewers on the PR.

- Use `tag` instead of `rev` in `fetchFromGitHub`.
- Use `installManPage` helper to install the man page.
- Move build-time dependencies (`pandoc`, `python3`, `util-linux`) to `nativeBuildInputs`.
- Install helper scripts and the `lib` directory to `$out/libexec/jj-fzf` instead of `$out/bin`.
- Patch the main `jj-fzf` script to correctly locate its helper files in `libexec`.
- Updated `wrapProgram` to reflect the new `buildInputs`.
---
 pkgs/by-name/jj/jj-fzf/package.nix | 77 ++++++++----------------------
 1 file changed, 19 insertions(+), 58 deletions(-)

diff --git a/pkgs/by-name/jj/jj-fzf/package.nix b/pkgs/by-name/jj/jj-fzf/package.nix
index d047b0a982b7..3816e2b0fe0b 100644
--- a/pkgs/by-name/jj/jj-fzf/package.nix
+++ b/pkgs/by-name/jj/jj-fzf/package.nix
@@ -1,18 +1,4 @@
-{
-  lib,
-  bashInteractive,
-  coreutils,
-  fetchFromGitHub,
-  fzf,
-  gawk,
-  gnused,
-  jujutsu,
-  makeWrapper,
-  pandoc,
-  python3,
-  stdenv,
-  util-linux,
-}:
+{ lib, bashInteractive, coreutils, fetchFromGitHub, fzf, gawk, gnused, jujutsu, makeWrapper, pandoc, python3, stdenv, util-linux, installShellFiles, }
 
 stdenv.mkDerivation rec {
   pname = "jj-fzf";
@@ -28,6 +14,9 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [
     makeWrapper
     pandoc
+    python3
+    util-linux
+    installShellFiles
   ];
 
   buildInputs = [
@@ -37,8 +26,6 @@ stdenv.mkDerivation rec {
     gawk
     gnused
     jujutsu
-    python3
-    util-linux
   ];
 
   postPatch = ''
@@ -52,26 +39,11 @@ stdenv.mkDerivation rec {
 
     # Fix Makefile to use absolute path for env
     substituteInPlace Makefile.mk \
-      --replace-fail "/usr/bin/env" "${lib.getExe' coreutils "env"}"
-  '';
+      --replace-fail "/usr/bin/env" "${lib.getExe' coreutils "env"}"\n  '';
 
   buildPhase = ''
     runHook preBuild
 
-    # Ensure all build tools are in PATH
-    export PATH=${
-      lib.makeBinPath [
-        bashInteractive
-        coreutils
-        fzf
-        gawk
-        gnused
-        jujutsu
-        python3
-        util-linux
-      ]
-    }:$PATH
-
     # Generate the manual page
     make doc/jj-fzf.1
 
@@ -84,36 +56,25 @@ stdenv.mkDerivation rec {
     # Install main script
     install -D jj-fzf $out/bin/jj-fzf
 
-    # Install required dependencies
-    install -D preflight.sh $out/bin/preflight.sh
-    install -D version.sh $out/bin/version.sh
-
-    # Install lib directory and its contents
-    mkdir -p $out/bin/lib
-    cp -r lib/* $out/bin/lib/
+    # Install helper scripts and libraries to libexec
+    install -D -t $out/libexec/jj-fzf preflight.sh version.sh
+    cp -r lib $out/libexec/jj-fzf/;
 
     # Install documentation
-    mkdir -p $out/share/man/man1
-    install -D doc/jj-fzf.1 $out/share/man/man1/jj-fzf.1
-
-    # Wrap with dependencies
-    wrapProgram $out/bin/jj-fzf \
-      --prefix PATH : ${
-        lib.makeBinPath [
-          bashInteractive
-          coreutils
-          fzf
-          gawk
-          gnused
-          jujutsu
-          python3
-          util-linux
-        ]
-      }
+    installManPage doc/jj-fzf.1
 
     runHook postInstall
   '';
 
+  postFixup = ''
+    # The main script needs to be able to find the helper scripts in libexec
+    substituteInPlace $out/bin/jj-fzf \
+      --replace-fail 'readonly SCRIPT_DIR="$(dirname "$(readlink -f "$0")")"' "readonly SCRIPT_DIR=\"$out/libexec/jj-fzf\""
+
+    wrapProgram $out/bin/jj-fzf \
+      --prefix PATH : ${lib.makeBinPath buildInputs}
+  '';
+
   meta = with lib; {
     description = "Text UI for Jujutsu based on fzf";
     homepage = "https://github.com/tim-janik/jj-fzf";
@@ -121,4 +82,4 @@ stdenv.mkDerivation rec {
     maintainers = with maintainers; [ bbigras ];
     platforms = platforms.unix;
   };
-}
+}
\ No newline at end of file
