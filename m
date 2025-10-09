From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] libretro.dolphin: update cmakeFlags
Date: Thu, 09 Oct 2025 11:41:52 +0000
Message-ID: <450251.patch.ca5f515bacfe@nixpkgs.nixlore.dev>
In-Reply-To: <450251@nixpkgs.nixlore.dev>
References: <450251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450251/commits/ca5f515bacfe77a789f3bf65003d49dd1fb43657
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emulators/libretro/cores/dolphin.nix         | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/emulators/libretro/cores/dolphin.nix b/pkgs/applications/emulators/libretro/cores/dolphin.nix
index dcd2ce40defc..f95ac50f2778 100644
--- a/pkgs/applications/emulators/libretro/cores/dolphin.nix
+++ b/pkgs/applications/emulators/libretro/cores/dolphin.nix
@@ -53,14 +53,16 @@ mkLibretroCore {
   ];
 
   makefile = "Makefile";
-  cmakeFlags = [
-    "-DLIBRETRO=ON"
-    "-DLIBRETRO_STATIC=1"
-    "-DENABLE_QT=OFF"
-    "-DENABLE_LTO=OFF"
-    "-DUSE_UPNP=OFF"
-    "-DUSE_DISCORD_PRESENCE=OFF"
+
+  cmakeFlags = with lib.strings; [
+    (cmakeBool "ENABLE_LTO" true)
+    (cmakeBool "ENABLE_NOGUI" false)
+    (cmakeBool "ENABLE_QT" false)
+    (cmakeBool "ENABLE_TESTS" false)
+    (cmakeBool "LIBRETRO" true)
+    (cmakeBool "USE_SHARED_ENET" false)
   ];
+
   dontUseCmakeBuildDir = true;
 
   meta = {
