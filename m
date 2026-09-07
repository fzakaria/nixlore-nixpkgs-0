From: "Irgendeinwer" <irgendeinwer@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/12] rush-lyrics: add playerctl runtime dependency
Date: Mon, 07 Sep 2026 11:48:51 +0000
Message-ID: <560856.patch.0428a6590607@nixpkgs.nixlore.dev>
In-Reply-To: <560856@nixpkgs.nixlore.dev>
References: <560856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560856/commits/0428a659060733b586df5b2d43bb3414a926d33d
X-GitHub-Login: Irgendeinwer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 44b1f9f3b30fbb791909e4aaf89ebc5b456b3cf0)
---
 pkgs/by-name/ru/rush-lyrics/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ru/rush-lyrics/package.nix b/pkgs/by-name/ru/rush-lyrics/package.nix
index 4e299eb77afb..64de5516745c 100644
--- a/pkgs/by-name/ru/rush-lyrics/package.nix
+++ b/pkgs/by-name/ru/rush-lyrics/package.nix
@@ -15,6 +15,7 @@
   libxtst,
   fontconfig,
   libxkbcommon,
+  playerctl,
 }:
 
 let
@@ -78,9 +79,10 @@ stdenv.mkDerivation (finalAttrs: {
     mkdir -p $out/share/rush-lyrics
     cp -r desktopApp/build/compose/binaries/main/app/Rush/* $out/share/rush-lyrics/
 
-    # Wrap runtime binary to prefix graphics libraries
+    # Wrap runtime binary to prefix graphics libraries and playerctl CLI
     makeWrapper $out/share/rush-lyrics/bin/Rush $out/bin/rush-lyrics \
-      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath runtimeLibs}"
+      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath runtimeLibs}" \
+      --prefix PATH : "${lib.makeBinPath [ playerctl ]}"
 
     # Install icon
     install -Dm644 fastlane/metadata/android/en-US/images/icon.png $out/share/icons/hicolor/512x512/apps/rush-lyrics.png
