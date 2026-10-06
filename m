From: "Adam Dinwoodie" <adam@dinwoodie.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] git: create the configure script
Date: Tue, 06 Oct 2026 08:55:59 +0000
Message-ID: <570813.patch.0586859b0083@nixpkgs.nixlore.dev>
In-Reply-To: <570813@nixpkgs.nixlore.dev>
References: <570813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570813/commits/0586859b00837b590a0248bc14cdf4116112e1f1
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Git release tarballs include a pre-generated configure script.  The
committed Git source code, however, don't.  This means that to build
from a source repository using a configure script, we need to first
generate that configure script.

Enable that behaviour unconditionally: the additional cost when building
from a release tarball is effectively nothing, and it makes it possible
to build Git in more esoteric configurations, for example by downstream
users who want to use the tip of Git's "main" or "next" branches for
testing.
---
 pkgs/by-name/gi/git/package.nix | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/pkgs/by-name/gi/git/package.nix b/pkgs/by-name/gi/git/package.nix
index eac3068789b6..4c5e74905498 100644
--- a/pkgs/by-name/gi/git/package.nix
+++ b/pkgs/by-name/gi/git/package.nix
@@ -3,6 +3,7 @@
   lib,
   stdenv,
   buildPackages,
+  autoconf,
   curl,
   openssl,
   zlib-ng,
@@ -123,6 +124,23 @@ stdenv.mkDerivation (finalAttrs: {
   enableParallelBuilding = true;
   enableParallelInstalling = true;
 
+  # Release tarballs contain a pre-generated configure script, but if `src` has
+  # been overridden (e.g. to build from Git's own Git repository), the
+  # configure script won't exist yet.
+  #
+  # Normally in Nixpkgs, we'd just add autoreconfHook as a build input, and
+  # that would (re)generate the script.  That's not sufficient here, as Git's
+  # Makefile recipe does some additional work.  By the time we've reimplemented
+  # that work in a preAutoreconfHook, we might as well just have used `make`
+  # anyway.
+  #
+  # When `make` gets called in the build and check phases, it's populated with
+  # a selection of extra flags and arguments.  They're not necessary here, so
+  # they're omitted for simplicity.
+  preConfigure = ''
+    make configure
+  '';
+
   patches = [
     # This patch does two things: (1) use the right name for `docbook2texi',
     # and (2) make sure `gitman.info' isn't produced since it's broken
@@ -163,6 +181,7 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   nativeBuildInputs = [
+    autoconf
     deterministic-host-uname
     gettext
     perlPackages.perl
