From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gcc: fix cygwin build
Date: Fri, 02 Jan 2026 17:00:50 +0000
Message-ID: <476299.patch.cde2dbab8159@nixpkgs.nixlore.dev>
In-Reply-To: <476299@nixpkgs.nixlore.dev>
References: <476299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476299/commits/cde2dbab8159959de3fb90ff6cd690d7b2ac469b
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/gcc/common/libgcc.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/compilers/gcc/common/libgcc.nix b/pkgs/development/compilers/gcc/common/libgcc.nix
index ead87e5e6630..c9f6a7793344 100644
--- a/pkgs/development/compilers/gcc/common/libgcc.nix
+++ b/pkgs/development/compilers/gcc/common/libgcc.nix
@@ -53,10 +53,9 @@ lib.pipe drv
         useLibgccFromTargetLibc = libcCross != null && libcCross ? passthru.libgcc;
 
         enableLibGccOutput =
-          (
-            !(stdenv.targetPlatform.isWindows || stdenv.targetPlatform.isCygwin)
-            || (lib.systems.equals stdenv.targetPlatform stdenv.hostPlatform)
-          )
+          # $libgcc logic is currently hardcoded for .so
+          !stdenv.hostPlatform.isPE
+          && !stdenv.targetPlatform.isPE
           && !langJit
           && !stdenv.hostPlatform.isDarwin
           && enableShared
