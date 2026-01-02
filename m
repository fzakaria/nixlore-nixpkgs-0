From: "Jarrad Hope" <jarrad@logos.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libvmaf: fix MinGW build (winpthreads)
Date: Fri, 02 Jan 2026 16:18:07 +0000
Message-ID: <476272.patch.d90d9470306c@nixpkgs.nixlore.dev>
In-Reply-To: <476272@nixpkgs.nixlore.dev>
References: <476272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476272/commits/d90d9470306cafdf33eea2bc8249dcf9d5c71fbb
X-GitHub-Login: 0xc1c4da
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

MinGW builds fail due to missing pthread support (headers/symbols).

Use winpthreads (windows.pthreads) and add -lpthread for explicit linking.

Also allow Windows platforms so pkgsCross.mingwW64 can evaluate/build it.
---
 pkgs/by-name/li/libvmaf/package.nix | 19 +++++++++++++++----
 1 file changed, 15 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/li/libvmaf/package.nix b/pkgs/by-name/li/libvmaf/package.nix
index 7b841808b423..ee7000f420bf 100644
--- a/pkgs/by-name/li/libvmaf/package.nix
+++ b/pkgs/by-name/li/libvmaf/package.nix
@@ -8,6 +8,7 @@
   nasm,
   ninja,
   testers,
+  windows,
   xxd,
 }:
 
@@ -31,13 +32,21 @@ stdenv.mkDerivation (finalAttrs: {
     xxd
   ];
 
+  buildInputs = lib.optional stdenv.hostPlatform.isMinGW windows.pthreads;
+
   postPatch = lib.optionalString stdenv.hostPlatform.isFreeBSD ''
     substituteInPlace meson.build --replace-fail '_XOPEN_SOURCE=600' '_XOPEN_SOURCE=700'
   '';
 
-  env = lib.optionalAttrs stdenv.hostPlatform.isFreeBSD {
-    NIX_CFLAGS_COMPILE = "-D__BSD_VISIBLE=1";
-  };
+  env =
+    lib.optionalAttrs stdenv.hostPlatform.isFreeBSD {
+      NIX_CFLAGS_COMPILE = "-D__BSD_VISIBLE=1";
+    }
+    // lib.optionalAttrs stdenv.hostPlatform.isMinGW {
+      # libvmaf includes <pthread.h> and expects -lpthread on MinGW.
+      # MSYS2's mingw-w64-vmaf similarly links pthread explicitly.
+      NIX_LDFLAGS = "-lpthread";
+    };
 
   mesonFlags = [ "-Denable_avx512=true" ];
 
@@ -65,6 +74,8 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.bsd2Patent;
     maintainers = [ lib.maintainers.cfsmp3 ];
     mainProgram = "vmaf";
-    platforms = lib.platforms.unix;
+    # MSYS2 ships a working MinGW build, and nixpkgs uses libvmaf in MinGW
+    # dependency chains (e.g. for AV1 tooling), so allow Windows targets.
+    platforms = lib.platforms.unix ++ lib.platforms.windows;
   };
 })
