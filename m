From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fish-fillets-ng: move icon to spec-compliant location
Date: Fri, 27 Feb 2026 08:42:39 +0000
Message-ID: <494640.patch.dad37b5a6319@nixpkgs.nixlore.dev>
In-Reply-To: <494640@nixpkgs.nixlore.dev>
References: <494640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494640/commits/dad37b5a6319abd7dfdb9ab00436fcc5f457cd22
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/fish-fillets-ng/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fi/fish-fillets-ng/package.nix b/pkgs/by-name/fi/fish-fillets-ng/package.nix
index 91526bdb4d5b..6b7866f15720 100644
--- a/pkgs/by-name/fi/fish-fillets-ng/package.nix
+++ b/pkgs/by-name/fi/fish-fillets-ng/package.nix
@@ -10,6 +10,7 @@
   SDL_mixer,
   SDL_image,
   SDL_ttf,
+  imagemagick,
 }:
 
 stdenv.mkDerivation rec {
@@ -28,7 +29,9 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [
     pkg-config
     copyDesktopItems
+    imagemagick
   ];
+
   buildInputs = [
     SDL
     lua5_1
@@ -61,7 +64,8 @@ stdenv.mkDerivation rec {
   postInstall = ''
     mkdir -p $out/share/games/fillets-ng
     tar -xf ${data} -C $out/share/games/fillets-ng --strip-components=1
-    install -Dm644 ${./icon.xpm} $out/share/pixmaps/fish-fillets-ng.xpm
+    mkdir -p $out/share/icons/hicolor/32x32/apps
+    magick ${./icon.xpm} $out/share/icons/hicolor/32x32/apps/fish-fillets-ng.png
   '';
 
   meta = {
