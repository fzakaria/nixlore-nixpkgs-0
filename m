From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ogre-next: Fix build on powerpc64-linux
Date: Fri, 06 Nov 2026 23:12:09 +0000
Message-ID: <584196.patch.51adea25f020@nixpkgs.nixlore.dev>
In-Reply-To: <584196@nixpkgs.nixlore.dev>
References: <584196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584196/commits/51adea25f020071909740c8c076cd1633f743ba5
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Both SIMD options are default-enabled and cause the build to fail on any architecture that isn't x86 or ARM.

Always override the defaults with explicit enabling/disabling, and enable/disable based on stdenv.hostPlatform.
For AArch64 & NEON SIMD, actually document the build error.
---
 pkgs/by-name/og/ogre-next/package.nix | 18 +++++++++++++-----
 1 file changed, 13 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/og/ogre-next/package.nix b/pkgs/by-name/og/ogre-next/package.nix
index c58e108a2c29..5ac79b829de8 100644
--- a/pkgs/by-name/og/ogre-next/package.nix
+++ b/pkgs/by-name/og/ogre-next/package.nix
@@ -110,16 +110,24 @@ stdenv.mkDerivation (finalAttrs: {
 
     # Framework bundles are incompatible with the Nix store
     (lib.cmakeBool "OGRE_BUILD_LIBS_AS_FRAMEWORKS" false)
+
+    # SIMD extension options are default-on, OGRE headers #error if SIMD requested but CPU arch not one that would have NEON/SSE2
+    # NEON on aarch64:
+    # /build/source/OgreMain/include/Math/Array/NEON/Single/OgreMathlibNEON.h:296:78: note: use '-flax-vector-conversions' to permit conversions between vectors with differing element types or numbers of subparts
+    #  296 |         static inline ArrayInt And( ArrayInt a, uint32 b ) { return vandq_s32( a, vdupq_n_u32( b ) ); }
+    #      |                                                                     ~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~
+    # /build/source/OgreMain/include/Math/Array/NEON/Single/OgreMathlibNEON.h:296:94: error: cannot convert 'uint32x4_t' to 'int32x4_t'
+    #  296 |         static inline ArrayInt And( ArrayInt a, uint32 b ) { return vandq_s32( a, vdupq_n_u32( b ) ); }
+    #      |                                                                                   ~~~~~~~~~~~^~~~~
+    #      |                                                                                              |
+    #      |                                                                                              uint32x4_t
+    (lib.cmakeBool "OGRE_SIMD_NEON" false)
+    (lib.cmakeBool "OGRE_SIMD_SSE2" stdenv.hostPlatform.isx86_64)
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     # GL3Plus requires Khronos headers not available on darwin; Metal is the
     # primary render system on macOS
     (lib.cmakeBool "OGRE_BUILD_RENDERSYSTEM_GL3PLUS" false)
-  ]
-  # Both NEON and SSE2 SIMD cause build failures on aarch64
-  ++ lib.optionals stdenv.hostPlatform.isAarch64 [
-    (lib.cmakeBool "OGRE_SIMD_NEON" false)
-    (lib.cmakeBool "OGRE_SIMD_SSE2" false)
   ];
 
   passthru.tests.pkg-config = testers.hasPkgConfigModules {
