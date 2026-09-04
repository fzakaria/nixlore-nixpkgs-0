From: "Irgendeinwer" <irgendeinwer@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rush-lyrics: add playerctl runtime dependency
Date: Fri, 04 Sep 2026 10:53:55 +0000
Message-ID: <559857.patch.44b1f9f3b30f@nixpkgs.nixlore.dev>
In-Reply-To: <559857@nixpkgs.nixlore.dev>
References: <559857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559857/commits/44b1f9f3b30fbb791909e4aaf89ebc5b456b3cf0
X-GitHub-Login: Irgendeinwer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rush-lyrics/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ru/rush-lyrics/package.nix b/pkgs/by-name/ru/rush-lyrics/package.nix
index 6486c9758d7f..7dfb88bc4797 100644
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
