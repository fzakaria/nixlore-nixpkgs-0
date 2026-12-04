From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/12] llvmPackages.libunwind: respect `enableShared` when targeting Windows
Date: Fri, 04 Dec 2026 15:37:18 +0000
Message-ID: <597544.patch.31fc0f101965@nixpkgs.nixlore.dev>
In-Reply-To: <597544@nixpkgs.nixlore.dev>
References: <597544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597544/commits/31fc0f10196586b1c7b21311b19d5f65eb101b68
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/llvm/common/libunwind/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/llvm/common/libunwind/default.nix b/pkgs/development/compilers/llvm/common/libunwind/default.nix
index e4c1ee1c3c9b..85213c55a14b 100644
--- a/pkgs/development/compilers/llvm/common/libunwind/default.nix
+++ b/pkgs/development/compilers/llvm/common/libunwind/default.nix
@@ -79,7 +79,7 @@ stdenv.mkDerivation (finalAttrs: {
       ln -s $out/lib/libunwind.so $out/lib/libgcc_s.so.1
     ''
     + lib.optionalString (doFakeLibgcc && stdenv.hostPlatform.isWindows) ''
-      ln -s $out/lib/libunwind.dll.a $out/lib/libgcc_s.dll.a
+      ln -s $out/lib/libunwind${lib.optionalString enableShared ".dll"}.a $out/lib/libgcc_s${lib.optionalString enableShared ".dll"}.a
     '';
 
   __structuredAttrs = true;
