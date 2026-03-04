From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oneanime: move icon to spec-compliant location
Date: Wed, 04 Mar 2026 01:19:13 +0000
Message-ID: <496423.patch.d11a55fe1ad6@nixpkgs.nixlore.dev>
In-Reply-To: <496423@nixpkgs.nixlore.dev>
References: <496423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496423/commits/d11a55fe1ad68821f5e2980e82f661de979747b0
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/on/oneanime/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/on/oneanime/package.nix b/pkgs/by-name/on/oneanime/package.nix
index f1d47bb9765a..abe59d250a28 100644
--- a/pkgs/by-name/on/oneanime/package.nix
+++ b/pkgs/by-name/on/oneanime/package.nix
@@ -13,6 +13,7 @@
   libpulseaudio,
   mpv-unwrapped,
   mimalloc,
+  imagemagick,
   runCommand,
   yq-go,
   _experimental-update-script-combinators,
@@ -129,6 +130,7 @@ flutter338.buildFlutterApplication {
   nativeBuildInputs = [
     autoPatchelfHook
     desktop-file-utils
+    imagemagick
   ];
 
   buildInputs = [
@@ -141,8 +143,9 @@ flutter338.buildFlutterApplication {
   ];
 
   postInstall = ''
+    mkdir -p $out/share/icons/hicolor/128x128/apps
     ln --symbolic --no-dereference --force ${mpv-unwrapped}/lib/libmpv.so.2 $out/app/oneanime/lib/libmpv.so.2
-    install -D --mode=0644 assets/images/logo/logo_android_2.png  $out/share/pixmaps/oneanime.png
+    magick assets/images/logo/logo_android_2.png -resize 128x128 $out/share/icons/hicolor/128x128/apps/oneanime.png
     desktop-file-edit oneAnime.desktop \
       --set-key="Icon" --set-value="oneanime"
     install -D --mode=0644 oneAnime.desktop --target-directory $out/share/applications
