From: "Ben Botwin" <ben.botwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] odin: update license from bsd3 to zlib
Date: Mon, 11 May 2026 07:00:29 +0000
Message-ID: <518950.patch.0f2bf59b4a9e@nixpkgs.nixlore.dev>
In-Reply-To: <518950@nixpkgs.nixlore.dev>
References: <518950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518950/commits/0f2bf59b4a9e32232d852978476cea1cbd3ee24d
X-GitHub-Login: benbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/od/odin/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/od/odin/package.nix b/pkgs/by-name/od/odin/package.nix
index 98f8edf8c523..3b97d1e6562e 100644
--- a/pkgs/by-name/od/odin/package.nix
+++ b/pkgs/by-name/od/odin/package.nix
@@ -6,7 +6,7 @@
   which,
   nix-update-script,
   wgpu-native,
-  enableWgpu ? true, #currently only available for x86_64-linux
+  enableWgpu ? true, # currently only available for x86_64-linux
 }:
 
 let
@@ -56,9 +56,9 @@ stdenv.mkDerivation (finalAttrs: {
     patchShebangs --build build_odin.sh
   ''
   + lib.optionalString (stdenv.hostPlatform.system == "x86_64-linux" && enableWgpu) ''
-        ${lib.optionalString (!stdenv.hostPlatform.isStatic)
-          "substituteInPlace vendor/wgpu/wgpu.odin --replace-fail \"#config(WGPU_SHARED, false)\" \"#config(WGPU_SHARED, true)\""
-        }
+    ${lib.optionalString (!stdenv.hostPlatform.isStatic)
+      "substituteInPlace vendor/wgpu/wgpu.odin --replace-fail \"#config(WGPU_SHARED, false)\" \"#config(WGPU_SHARED, true)\""
+    }
   '';
 
   env.LLVM_CONFIG = lib.getExe' llvmPackages.llvm.dev "llvm-config";
@@ -114,7 +114,7 @@ stdenv.mkDerivation (finalAttrs: {
     downloadPage = "https://github.com/odin-lang/Odin";
     homepage = "https://odin-lang.org/";
     changelog = "https://github.com/odin-lang/Odin/releases/tag/${finalAttrs.version}";
-    license = lib.licenses.bsd3;
+    license = lib.licenses.zlib;
     mainProgram = "odin";
     maintainers = with lib.maintainers; [
       astavie
