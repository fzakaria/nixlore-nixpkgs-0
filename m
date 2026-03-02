From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] speed-dreams: move icon to spec-compliant location
Date: Mon, 02 Mar 2026 10:44:43 +0000
Message-ID: <495784.patch.e74913732825@nixpkgs.nixlore.dev>
In-Reply-To: <495784@nixpkgs.nixlore.dev>
References: <495784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495784/commits/e74913732825a7cffdbbfacbe29df4a427a85608
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/speed-dreams/package.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/sp/speed-dreams/package.nix b/pkgs/by-name/sp/speed-dreams/package.nix
index 8db85914984d..226157212a55 100644
--- a/pkgs/by-name/sp/speed-dreams/package.nix
+++ b/pkgs/by-name/sp/speed-dreams/package.nix
@@ -100,13 +100,14 @@ stdenv.mkDerivation (finalAttrs: {
 
   postInstall = ''
     substituteInPlace "$out/share/applications/speed-dreams.desktop" \
-      --replace-fail "Exec=$out/games/speed-dreams-2" "Exec=$out/bin/speed-dreams"
+      --replace-fail "Exec=$out/games/speed-dreams-2" "Exec=speed-dreams"
     ${lib.optionalString stdenv.isLinux ''
       # Symlink for desktop icon
-      mkdir -p $out/share/pixmaps/
-      ln -s "$out/share/games/speed-dreams-2/data/icons/icon.png" "$out/share/pixmaps/speed-dreams-2.png"
+      mkdir -p $out/share/icons/hicolor/{96x96,scalable}/apps
+      ln -s "$out/share/games/speed-dreams-2/data/icons/icon.png" "$out/share/icons/hicolor/96x96/apps/speed-dreams-2.png"
+      ln -s "$out/share/games/speed-dreams-2/data/icons/icon.svg" "$out/share/icons/hicolor/scalable/apps/speed-dreams-2.svg"
       substituteInPlace "$out/share/applications/speed-dreams.desktop" \
-        --replace-fail "Icon=/build/speed-dreams-code/speed-dreams-data/data/data/icons/icon.png" "Icon=$out/share/pixmaps/speed-dreams-2.png"
+        --replace-fail "Icon=/build/speed-dreams-code/speed-dreams-data/data/data/icons/icon.png" "Icon=speed-dreams-2"
     ''}
   '';
 
