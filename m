From: "Adam Dinwoodie" <adam@dinwoodie.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 099/100] riseup-vpn: stop building Debian release tarballs
Date: Sun, 06 Dec 2026 01:24:45 +0000
Message-ID: <598159.patch.ca5330c659b6@nixpkgs.nixlore.dev>
In-Reply-To: <598159@nixpkgs.nixlore.dev>
References: <598159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598159/commits/ca5330c659b62d49faaf77e421324d229fda9a0c
X-GitHub-Login: VlaDexa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By default, the `make vendor` command for riseup-vpn will generate a
source tarball.  This seems to be intended for the Debian release
process, and isn't consumed anywhere else in the build/install process,
so Nixpkgs can skip this unnecessary step.

This also means the build process no longer needs to depend on git: the
only reason it was a build dependency previously was the tarball was
generated using `git archive`.

(cherry picked from commit 28cbfbc8871f642f2498fc1f3b04326be677fb3a)
---
 pkgs/by-name/ri/riseup-vpn/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ri/riseup-vpn/package.nix b/pkgs/by-name/ri/riseup-vpn/package.nix
index ab500520699f..466114b532c2 100644
--- a/pkgs/by-name/ri/riseup-vpn/package.nix
+++ b/pkgs/by-name/ri/riseup-vpn/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   replaceVars,
-  git,
   fetchFromGitLab,
   buildGoModule,
   python3,
@@ -72,7 +71,6 @@ buildGoModule (finalAttrs: {
 
   nativeBuildInputs = [
     cmake
-    git
     pkg-config
     python3
     python3Packages.wrapPython
@@ -113,7 +111,10 @@ buildGoModule (finalAttrs: {
   buildPhase = ''
     runHook preBuild
 
-    make vendor
+    # Build files needed for non-default VPN vendors.
+    # Omit building the distribution tarball: that's part of the Debian
+    # distribution process and isn't needed for Nixpkgs.
+    make -otgz vendor
 
     # TODO: this is a hack that copies the qrc file that should by built by qmlcachegen
     # qmlcachegen is in qtdeclarative/libexec, but qmake is in qtbase/bin
