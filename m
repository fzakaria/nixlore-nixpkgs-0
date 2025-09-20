From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/19] gcc: disable libgcc output on cygwin
Date: Sat, 20 Sep 2025 00:10:54 +0000
Message-ID: <444470.patch.bff4b038d8e7@nixpkgs.nixlore.dev>
In-Reply-To: <444470@nixpkgs.nixlore.dev>
References: <444470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444470/commits/bff4b038d8e75c66cabfe7999c4296d155f5924d
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/gcc/common/libgcc.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/gcc/common/libgcc.nix b/pkgs/development/compilers/gcc/common/libgcc.nix
index e0437bc6e6e0..ead87e5e6630 100644
--- a/pkgs/development/compilers/gcc/common/libgcc.nix
+++ b/pkgs/development/compilers/gcc/common/libgcc.nix
@@ -53,7 +53,10 @@ lib.pipe drv
         useLibgccFromTargetLibc = libcCross != null && libcCross ? passthru.libgcc;
 
         enableLibGccOutput =
-          (!stdenv.targetPlatform.isWindows || (lib.systems.equals stdenv.targetPlatform stdenv.hostPlatform))
+          (
+            !(stdenv.targetPlatform.isWindows || stdenv.targetPlatform.isCygwin)
+            || (lib.systems.equals stdenv.targetPlatform stdenv.hostPlatform)
+          )
           && !langJit
           && !stdenv.hostPlatform.isDarwin
           && enableShared
