From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 088/100] strace: enable structuredAttrs, move enableParallelBuilding
Date: Thu, 20 Aug 2026 07:06:30 +0000
Message-ID: <554614.patch.8c5882a4d84e@nixpkgs.nixlore.dev>
In-Reply-To: <554614@nixpkgs.nixlore.dev>
References: <554614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554614/commits/8c5882a4d84e1fa359b95a345d664301cb277327
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So this option doesn't interrupt the lists of various inputs.
---
 pkgs/by-name/st/strace/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/st/strace/package.nix b/pkgs/by-name/st/strace/package.nix
index a93b32106f78..1919c9e29903 100644
--- a/pkgs/by-name/st/strace/package.nix
+++ b/pkgs/by-name/st/strace/package.nix
@@ -29,8 +29,6 @@ stdenv.mkDerivation (finalAttrs: {
   depsBuildBuild = [ buildPackages.stdenv.cc ];
   nativeBuildInputs = [ perl ];
 
-  enableParallelBuilding = true;
-
   buildInputs = [
     bashNonInteractive # for strace-log-merge shebang
     # libunwind for -k.
@@ -41,6 +39,7 @@ stdenv.mkDerivation (finalAttrs: {
   # -kk
   ++ lib.optional (lib.meta.availableOn stdenv.hostPlatform elfutils) elfutils;
 
+  enableParallelBuilding = true;
   strictDeps = true;
 
   configureFlags = [
@@ -54,6 +53,8 @@ stdenv.mkDerivation (finalAttrs: {
     rev-prefix = "v";
   };
 
+  __structuredAttrs = true;
+
   meta = {
     homepage = "https://strace.io/";
     description = "System call tracer for Linux";
