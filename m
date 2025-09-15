From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llvmPackages.libunwind: fix static builds
Date: Mon, 15 Sep 2025 02:02:10 +0000
Message-ID: <443040.patch.5f30a08c6745@nixpkgs.nixlore.dev>
In-Reply-To: <443040@nixpkgs.nixlore.dev>
References: <443040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443040/commits/5f30a08c6745bc314cab1fa24422c397e42c929e
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/llvm/common/libunwind/default.nix            | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/llvm/common/libunwind/default.nix b/pkgs/development/compilers/llvm/common/libunwind/default.nix
index 188ba578c994..4cca2991ae5f 100644
--- a/pkgs/development/compilers/llvm/common/libunwind/default.nix
+++ b/pkgs/development/compilers/llvm/common/libunwind/default.nix
@@ -109,9 +109,12 @@ stdenv.mkDerivation (
       + lib.optionalString (enableShared && stdenv.hostPlatform.isWindows) ''
         ln -s $out/lib/libunwind.dll.a $out/lib/libunwind_shared.dll.a
       ''
+      + lib.optionalString (doFakeLibgcc && !stdenv.hostPlatform.isWindows && enableShared) ''
+        ln -s $out/lib/libunwind${stdenv.hostPlatform.extensions.sharedLibrary} $out/lib/libgcc_s${stdenv.hostPlatform.extensions.sharedLibrary}
+        ln -s $out/lib/libunwind${stdenv.hostPlatform.extensions.sharedLibrary} $out/lib/libgcc_s${stdenv.hostPlatform.extensions.sharedLibrary}.1
+      ''
       + lib.optionalString (doFakeLibgcc && !stdenv.hostPlatform.isWindows) ''
-        ln -s $out/lib/libunwind.so $out/lib/libgcc_s.so
-        ln -s $out/lib/libunwind.so $out/lib/libgcc_s.so.1
+        ln -s $out/lib/libunwind${stdenv.hostPlatform.extensions.staticLibrary} $out/lib/libgcc${stdenv.hostPlatform.extensions.staticLibrary}
       ''
       + lib.optionalString (doFakeLibgcc && stdenv.hostPlatform.isWindows) ''
         ln -s $out/lib/libunwind.dll.a $out/lib/libgcc_s.dll.a
