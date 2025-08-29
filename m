From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] wipefreespace: 2.6 -> 3.0
Date: Fri, 29 Aug 2025 04:38:45 +0000
Message-ID: <438122.patch.9c5e2eab95b0@nixpkgs.nixlore.dev>
In-Reply-To: <438122@nixpkgs.nixlore.dev>
References: <438122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438122/commits/9c5e2eab95b0a0c85f2138c2b4dda4a0ae9d9426
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/bogdro/wipefreespace/compare/2.6...3.0
---
 pkgs/by-name/wi/wipefreespace/package.nix | 41 ++++++++++-------------
 1 file changed, 17 insertions(+), 24 deletions(-)

diff --git a/pkgs/by-name/wi/wipefreespace/package.nix b/pkgs/by-name/wi/wipefreespace/package.nix
index 111453bc5765..3b56b2026837 100644
--- a/pkgs/by-name/wi/wipefreespace/package.nix
+++ b/pkgs/by-name/wi/wipefreespace/package.nix
@@ -1,49 +1,42 @@
 {
-  stdenv,
   lib,
-  fetchurl,
+  stdenv,
+  fetchFromGitHub,
+  gettext,
+  texinfo,
+  xfsprogs,
   e2fsprogs,
+  libcap,
   ntfs3g,
-  xfsprogs,
-  reiser4progs,
-  libaal,
-  jfsutils,
-  libuuid,
-  texinfo,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "wipefreespace";
-  version = "2.6";
+  version = "3.0";
 
-  src = fetchurl {
-    url = "mirror://sourceforge/project/wipefreespace/wipefreespace/${version}/wipefreespace-${version}.tar.gz";
-    hash = "sha256-Pt6MDQ9wSJbL4tW/qckTpFsvE9FdXIkp/QmnYSlWR/M=";
+  src = fetchFromGitHub {
+    owner = "bogdro";
+    repo = "wipefreespace";
+    tag = finalAttrs.version;
+    hash = "sha256-zWjMCWQNPPly8xJ7jQraGHi4OLuNrnpNVQC2CRyHUlw=";
   };
 
   nativeBuildInputs = [
+    gettext
     texinfo
+    xfsprogs
   ];
 
   # missed: Reiser3 FAT12/16/32 MinixFS HFS+ OCFS
   buildInputs = [
     e2fsprogs
+    libcap
     ntfs3g
     xfsprogs
-    reiser4progs
-    libaal
-    jfsutils
-    libuuid
   ];
 
   strictDeps = true;
 
-  preConfigure = ''
-    export PATH=$PATH:${xfsprogs}/bin
-    export CFLAGS=-I${jfsutils}/include
-    export LDFLAGS="-L${jfsutils}/lib -L${reiser4progs}/lib"
-  '';
-
   meta = with lib; {
     description = "Program which will securely wipe the free space";
     homepage = "https://wipefreespace.sourceforge.io";
@@ -52,4 +45,4 @@ stdenv.mkDerivation rec {
     maintainers = with maintainers; [ catap ];
     mainProgram = "wipefreespace";
   };
-}
+})
