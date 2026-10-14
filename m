From: "randomizedcoder dave.seddon.ca@gmail.com" <dave.seddon.ca@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/36] blender: fix HIP library lookup for ROCm 10
Date: Wed, 14 Oct 2026 04:44:14 +0000
Message-ID: <573885.patch.34eede40e5ca@nixpkgs.nixlore.dev>
In-Reply-To: <573885@nixpkgs.nixlore.dev>
References: <573885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573885/commits/34eede40e5ca917e789ba06b155d02bf8a452fdd
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hipew.c dlopens HIP by trying a list of candidate sonames. The ROCm
postPatch rewrote "/opt/rocm/hip/lib/libamdhip64.so.N" to clr's store
path, with N = lib.versions.major rocmPackages.clr.version. That broke
at ROCm 10: clr.version is 10.x, but HIP's own soname major is still 7
(hip's VERSION reads 7.15.0; clr ships libamdhip64.so.7). So ".so.10"
matched nothing in hipew.c and --replace-fail aborted the build.

Rewrite the always-present bare "libamdhip64.so" candidate to clr's
absolute store path instead, dropping the version coupling entirely.

Assisted-by: Claude Code (Claude Opus 4.8, Claude Fable 5.1)
---
 pkgs/by-name/bl/blender/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bl/blender/package.nix b/pkgs/by-name/bl/blender/package.nix
index 8066aba004cc..45196b023659 100644
--- a/pkgs/by-name/bl/blender/package.nix
+++ b/pkgs/by-name/bl/blender/package.nix
@@ -165,8 +165,12 @@ stdenv'.mkDerivation (finalAttrs: {
                 '${lib.getLib brotli}/lib/libbrotlidec.dylib'
   '')
   + (lib.optionalString rocmSupport ''
-    substituteInPlace extern/hipew/src/hipew.c --replace-fail '"/opt/rocm/hip/lib/libamdhip64.so.${lib.versions.major rocmPackages.clr.version}"' '"${rocmPackages.clr}/lib/libamdhip64.so"'
-    substituteInPlace extern/hipew/src/hipew.c --replace-fail '"opt/rocm/hip/bin"' '"${rocmPackages.clr}/bin"'
+    # Point hipew's bare "libamdhip64.so" candidate at clr. The HIP soname
+    # major (libamdhip64.so.7) no longer matches the ROCm release major, so
+    # keying the path off clr.version breaks on ROCm 10.
+    substituteInPlace extern/hipew/src/hipew.c \
+      --replace-fail '"libamdhip64.so"' '"${rocmPackages.clr}/lib/libamdhip64.so"' \
+      --replace-fail '"opt/rocm/hip/bin"' '"${rocmPackages.clr}/bin"'
   '')
   + (lib.optionalString oneapiSupport ''
     substituteInPlace intern/cycles/kernel/device/oneapi/CMakeLists.txt \
