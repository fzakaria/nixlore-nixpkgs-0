From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_mirth:_0-unstable-2026-05-28_=E2=86=92_0-unstable-2?= =?utf-8?q?026-10-28?=
Date: Sat, 31 Oct 2026 17:42:35 +0000
Message-ID: <581477.patch.efacf4b5dbd7@nixpkgs.nixlore.dev>
In-Reply-To: <581477@nixpkgs.nixlore.dev>
References: <581477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581477/commits/efacf4b5dbd7501a10ed2dce164352ad32761bee
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The primary forge moved from SourceHut to Codeberg. The other 2 are
listed as mirrors so they can be used as potential fallbacks.
---
 pkgs/by-name/mi/mirth/package.nix | 25 ++++++++++++++-----------
 1 file changed, 14 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/mi/mirth/package.nix b/pkgs/by-name/mi/mirth/package.nix
index c4052b999f06..6fb42ca1e7cf 100644
--- a/pkgs/by-name/mi/mirth/package.nix
+++ b/pkgs/by-name/mi/mirth/package.nix
@@ -1,24 +1,28 @@
 {
   lib,
-  fetchFromSourcehut,
+  fetchzip,
   buildPackages,
   stdenv,
   makeBinaryWrapper,
 }:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "mirth";
-  version = "0-unstable-2026-05-28";
+  version = "0-unstable-2026-10-28";
+  gitRev = "966c78fd600ac9b87184c12aec5551ba31233b86";
+  __structuredAttrs = true;
 
-  src = fetchFromSourcehut {
-    owner = "~typeswitch";
-    repo = "mirth";
-    rev = "b180112a547cb803e3bf5720a0bb08f8bffa9742";
-    hash = "sha256-6nd1DrN3sGobmOh+E/8hYUFW2tBSFLdaEPXrViKDVSc=";
+  src = fetchzip {
+    urls = [
+      "https://codeberg.org/typeswitch/mirth/archive/${finalAttrs.gitRev}.tar.gz"
+      "https://github.com/mirth-lang/mirth/archive/${finalAttrs.gitRev}.zip"
+      "https://git.sr.ht/~typeswitch/mirth/archive/${finalAttrs.gitRev}.tar.gz"
+    ];
+    hash = "sha256-ir/dscN1eQmCFyEU8MMUUGgxsa6NGl8pcQ4sQKAAUQo=";
   };
 
   postPatch =
-    # Bug report: https://todo.sr.ht/~typeswitch/mirth/16
+    # Bug report: https://codeberg.org/typeswitch/mirth/issues/1
     lib.optionalString (with stdenv.buildPlatform; isAarch64 && isLinux) ''
       substituteInPlace bin/mirth0.c \
         --replace-fail "WRAP_I63(24LL);" "WRAP_I63(16LL);"
@@ -48,7 +52,6 @@ stdenv.mkDerivation {
   ];
 
   strictDeps = true;
-  __structuredAttrs = true;
 
   depsBuildBuild = [ buildPackages.stdenv.cc ];
 
@@ -110,4 +113,4 @@ stdenv.mkDerivation {
     ];
     maintainers = with lib.maintainers; [ toastal ];
   };
-}
+})
