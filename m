From: =?utf-8?q?=F0=9D=91=B7=F0=9D=92=89=F0=9D=92=8A=F0=9D=92=8D=F0=9D=92=90?= =?utf-8?q?=F0=9D=92=84=F0=9D=92=82=F0=9D=92=8D=F0=9D=92=9A=F0=9D=92=94?= =?utf-8?q?=F0=9D=92=95?= <regime_skylark.0y@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] system-syzygy: improve desktop integration
Date: Tue, 02 Jun 2026 18:19:36 +0000
Message-ID: <527244.patch.5d5c0074b888@nixpkgs.nixlore.dev>
In-Reply-To: <527244@nixpkgs.nixlore.dev>
References: <527244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527244/commits/5d5c0074b8883b6441559b9f8e175855a8a1b504
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sy/system-syzygy/package.nix | 45 +++++++++++++++++------
 1 file changed, 33 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/sy/system-syzygy/package.nix b/pkgs/by-name/sy/system-syzygy/package.nix
index 100ce2a6fe64..ad1705c8d5fc 100644
--- a/pkgs/by-name/sy/system-syzygy/package.nix
+++ b/pkgs/by-name/sy/system-syzygy/package.nix
@@ -5,18 +5,10 @@
   fetchFromGitHub,
   SDL2,
   makeWrapper,
+  copyDesktopItems,
   makeDesktopItem,
 }:
 
-let
-  desktopFile = makeDesktopItem {
-    name = "system-syzygy";
-    exec = "@out@/bin/syzygy";
-    comment = "A puzzle game";
-    desktopName = "System Syzygy";
-    categories = [ "Game" ];
-  };
-in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "system-syzygy";
   version = "1.0.2";
@@ -28,17 +20,46 @@ rustPlatform.buildRustPackage (finalAttrs: {
     hash = "sha256-wxe9+r3tWRXiznvjvxsmTgUC7YVKgbt+I3Q8A/WtcN0=";
   };
 
-  nativeBuildInputs = [ makeWrapper ];
+  # nixpkgs SDL2 uses pkg-config, not the macOS SDL2 framework.
+  postPatch = ''
+    substituteInPlace Cargo.toml \
+      --replace-fail \
+        'features = ["unsafe_textures", "use_mac_framework"]' \
+        'features = ["unsafe_textures"]'
+  '';
+
+  nativeBuildInputs = [
+    makeWrapper
+    copyDesktopItems
+  ];
   buildInputs = [ SDL2 ];
 
   cargoHash = "sha256-H/iG6vsmtpBGYBBqNQG5EpyZaUtfXfVaHv4fkxwqrD0=";
 
+  desktopItems = [
+    (makeDesktopItem {
+      name = "system-syzygy";
+      exec = "syzygy";
+      icon = "syzygy";
+      comment = "A narrative meta-puzzle game";
+      desktopName = "System Syzygy";
+      categories = [ "Game" ];
+    })
+  ];
+
   postInstall = ''
+    hicolor="$out/share/icons/hicolor"
     mkdir -p $out/share/syzygy/
     cp -r ${finalAttrs.src}/data/* $out/share/syzygy/
     wrapProgram $out/bin/syzygy --set SYZYGY_DATA_DIR $out/share/syzygy
-    mkdir -p $out/share/applications
-    substituteAll ${desktopFile}/share/applications/system-syzygy.desktop $out/share/applications/system-syzygy.desktop
+
+    for res in 128x128 32x32 512x512; do
+      install -Dm644 data/icon/$res.png \
+        "$hicolor/$res/apps/syzygy.png"
+    done
+
+    install -Dm644 data/icon/512x512@2x.png \
+      "$hicolor/512x512@2/apps/syzygy.png"
   '';
 
   meta = {
