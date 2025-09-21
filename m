From: "Pascal Jungblut" <mail@pascalj.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] dolphin-emu-primehack: mark broken
Date: Sun, 21 Sep 2025 09:36:50 +0000
Message-ID: <444918.patch.0cdd44fa01aa@nixpkgs.nixlore.dev>
In-Reply-To: <444918@nixpkgs.nixlore.dev>
References: <444918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444918/commits/0cdd44fa01aa5d88222a2c0e73d682477edf4195
X-GitHub-Login: pascalj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/dolphin-emu-primehack/package.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/do/dolphin-emu-primehack/package.nix b/pkgs/by-name/do/dolphin-emu-primehack/package.nix
index 78a2f375b132..f9789f82edd0 100644
--- a/pkgs/by-name/do/dolphin-emu-primehack/package.nix
+++ b/pkgs/by-name/do/dolphin-emu-primehack/package.nix
@@ -12,7 +12,7 @@
   curl,
   enet,
   ffmpeg,
-  fmt_9,
+  fmt,
   gettext,
   libGL,
   libGLU,
@@ -68,6 +68,11 @@ stdenv.mkDerivation (finalAttrs: {
       url = "https://github.com/dolphin-emu/dolphin/commit/8edef722ce1aae65d5a39faf58753044de48b6e0.patch?full_index=1";
       hash = "sha256-QEG0p+AzrExWrOxL0qRPa+60GlL0DlLyVBrbG6pGuog=";
     })
+    # Patch for fmt after v9. Does not apply cleanly.
+    (fetchpatch2 {
+      url = "https://github.com/dolphin-emu/dolphin/commit/4b65cc9a4c51af4308f748b3e7bf25d80db83860.patch?full_index=1";
+      hash = "sha256-tby+gEzjn0sMF1t6d4HhtN7CIUXa0om2zyxrJCqNG4c=";
+    })
   ];
 
   nativeBuildInputs = [
@@ -82,7 +87,7 @@ stdenv.mkDerivation (finalAttrs: {
     curl
     enet
     ffmpeg
-    fmt_9
+    fmt
     gettext
     libGL
     libGLU
@@ -178,7 +183,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/shiiion/dolphin";
     description = "Gamecube/Wii/Triforce emulator for x86_64 and ARMv8";
     license = lib.licenses.gpl2Plus;
-    broken = stdenv.hostPlatform.isDarwin;
+    broken = true;
     platforms = lib.platforms.unix;
   };
 })
