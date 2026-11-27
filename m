From: "bitbloxhub" <45184892+bitbloxhub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] faust2: 2.85.9 -> 2.88.0
Date: Fri, 27 Nov 2026 19:57:24 +0000
Message-ID: <594326.patch.267e8cc47ee9@nixpkgs.nixlore.dev>
In-Reply-To: <594326@nixpkgs.nixlore.dev>
References: <594326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594326/commits/267e8cc47ee925922ebd5c84724fbd14977094b7
X-GitHub-Login: bitbloxhub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

autodiff was removed upstream, see https://github.com/grame-cncm/faust/commit/fbfdbd1.
---
 pkgs/by-name/fa/faust2/package.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/fa/faust2/package.nix b/pkgs/by-name/fa/faust2/package.nix
index 36c04273cd5a..f8d90bc272da 100644
--- a/pkgs/by-name/fa/faust2/package.nix
+++ b/pkgs/by-name/fa/faust2/package.nix
@@ -18,19 +18,18 @@
   p11-kit,
   which,
   ncurses,
-  fetchpatch,
   nix-update-script,
 }:
 
 let
 
-  version = "2.85.9";
+  version = "2.88.0";
 
   src = fetchFromGitHub {
     owner = "grame-cncm";
     repo = "faust";
     tag = version;
-    hash = "sha256-aUIbvMShhzi0QmFwZUOodzl3BY5TGt3TdquSeZ44C2k=";
+    hash = "sha256-S6P0WqxnCvMp7DsbAnGkBZg/wOedu4b9TggcGA2iQdw=";
     fetchSubmodules = true;
   };
 
@@ -114,7 +113,7 @@ let
 
         cd ..
         shopt -s globstar
-        for f in **/Makefile **/Makefile.library **/CMakeLists.txt build/Make.llvm.static embedded/faustjava/faust2engine architecture/autodiff/autodiff.sh source/tools/faust2appls/* **/llvm.cmake tools/benchmark/faust2object; do
+        for f in **/Makefile **/Makefile.library **/CMakeLists.txt build/Make.llvm.static embedded/faustjava/faust2engine source/tools/faust2appls/* **/llvm.cmake tools/benchmark/faust2object; do
           echo $f "llvm-config${lib.optionalString (stdenv.hostPlatform != stdenv.buildPlatform) "-native"}"
           substituteInPlace $f \
             --replace-quiet "llvm-config" "llvm-config${
