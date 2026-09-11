From: "Aiden Schembri" <aidsch0605@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] skia: 144-unstable-2025-12-02 -> 148-unstable-2026-04-14
Date: Fri, 11 Sep 2026 17:35:40 +0000
Message-ID: <562350.patch.954825b9a2ec@nixpkgs.nixlore.dev>
In-Reply-To: <562350@nixpkgs.nixlore.dev>
References: <562350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562350/commits/954825b9a2eccfc54062b20c2d2f676c434cf4ef
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sk/skia/package.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/sk/skia/package.nix b/pkgs/by-name/sk/skia/package.nix
index 5cc59f996518..367314a7e29a 100644
--- a/pkgs/by-name/sk/skia/package.nix
+++ b/pkgs/by-name/sk/skia/package.nix
@@ -30,14 +30,15 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "skia";
   # Version from https://skia.googlesource.com/skia/+/refs/heads/main/RELEASE_NOTES.md
   # or https://chromiumdash.appspot.com/releases
-  # plus date of the tip of the corresponding chrome/m$version branch
-  version = "144-unstable-2025-12-02";
+  # plus the date of the selected commit on the corresponding chrome/m$version branch
+  version = "148-unstable-2026-04-14";
 
   src = fetchgit {
     url = "https://skia.googlesource.com/skia.git";
-    # Tip of the chrome/m$version branch
-    rev = "ee20d565acb08dece4a32e3f209cdd41119015ca";
-    hash = "sha256-0LiFK/8873gei70iVhNGRlcFeGIp7tjDEfxTBz1LYv8=";
+    # Revision used by Ladybird's vcpkg baseline:
+    # https://github.com/microsoft/vcpkg/blob/7f3781e19cc7d4e4882a4caec01668c6f7b5c163/ports/skia/portfile.cmake
+    rev = "e7c90ecca9444fe09598f1630ab7cee2c0ee027a";
+    hash = "sha256-2+fxWqkNBStoN6l5Y3xMqkwvh69sCU6A//wz8fMnmjY=";
   };
 
   patches = [
@@ -120,6 +121,7 @@ stdenv.mkDerivation (finalAttrs: {
     ]
     ++ lib.optionals enableVulkan [
       "skia_use_vulkan=true"
+      "extra_cflags+=[\"-DSK_USE_EXTERNAL_VULKAN_HEADERS\"]"
     ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin [
       "skia_use_fontconfig=true"
