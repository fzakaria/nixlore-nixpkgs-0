From: "Greg Hellings" <greg.hellings@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libunwind: fix dangling symlink errors
Date: Sat, 19 Jul 2025 15:42:16 +0000
Message-ID: <426695.patch.c42846266d2d@nixpkgs.nixlore.dev>
In-Reply-To: <426695@nixpkgs.nixlore.dev>
References: <426695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426695/commits/c42846266d2d281798028bbaae415b8d95fbdd61
X-GitHub-Login: greg-hellings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Windows ucrt for aarch64 crossPkgs fail building because of the dangling
symlinks this code introduces
---
 pkgs/development/compilers/llvm/common/libunwind/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/llvm/common/libunwind/default.nix b/pkgs/development/compilers/llvm/common/libunwind/default.nix
index 25520428bacb..20c0287a08e2 100644
--- a/pkgs/development/compilers/llvm/common/libunwind/default.nix
+++ b/pkgs/development/compilers/llvm/common/libunwind/default.nix
@@ -107,9 +107,12 @@ stdenv.mkDerivation (
       + lib.optionalString (enableShared && stdenv.hostPlatform.isWindows) ''
         ln -s $out/lib/libunwind.dll.a $out/lib/libunwind_shared.dll.a
       ''
-      + lib.optionalString (doFakeLibgcc) ''
+      + lib.optionalString (doFakeLibgcc && !stdenv.hostPlatform.isWindows) ''
         ln -s $out/lib/libunwind.so $out/lib/libgcc_s.so
         ln -s $out/lib/libunwind.so $out/lib/libgcc_s.so.1
+      ''
+      + lib.optionalString (doFakeLibgcc && stdenv.hostPlatform.isWindows) ''
+        ln -s $out/lib/libunwind.dll.a $out/lib/libgcc_s.dll.a
       '';
 
     meta = llvm_meta // {
