From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] box64: Enable new DynaRec on powerpc64le
Date: Wed, 22 Apr 2026 11:03:16 +0000
Message-ID: <512337.patch.8dcee6bba035@nixpkgs.nixlore.dev>
In-Reply-To: <512337@nixpkgs.nixlore.dev>
References: <512337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512337/commits/8dcee6bba035d74836b55162d7b8f05ffa34db8a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/box64/default.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/emulators/box64/default.nix b/pkgs/applications/emulators/box64/default.nix
index 8017b8bb2480..b45e693c482b 100644
--- a/pkgs/applications/emulators/box64/default.nix
+++ b/pkgs/applications/emulators/box64/default.nix
@@ -16,7 +16,10 @@
 assert
   withDynarec
   -> (
-    stdenv.hostPlatform.isAarch64 || stdenv.hostPlatform.isRiscV64 || stdenv.hostPlatform.isLoongArch64
+    stdenv.hostPlatform.isAarch64
+    || stdenv.hostPlatform.isRiscV64
+    || stdenv.hostPlatform.isLoongArch64
+    || (stdenv.hostPlatform.isPower64 && stdenv.hostPlatform.isLittleEndian)
   );
 
 stdenv.mkDerivation (finalAttrs: {
@@ -60,6 +63,9 @@ stdenv.mkDerivation (finalAttrs: {
     # Arch dynarec
     (lib.cmakeBool "ARM_DYNAREC" (withDynarec && stdenv.hostPlatform.isAarch64))
     (lib.cmakeBool "RV64_DYNAREC" (withDynarec && stdenv.hostPlatform.isRiscV64))
+    (lib.cmakeBool "PPC64LE_DYNAREC" (
+      withDynarec && (stdenv.hostPlatform.isPower64 && stdenv.hostPlatform.isLittleEndian)
+    ))
     (lib.cmakeBool "LARCH64_DYNAREC" (withDynarec && stdenv.hostPlatform.isLoongArch64))
   ];
 
