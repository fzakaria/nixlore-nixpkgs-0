From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] a-keys-path: move icon to spec-compliant location
Date: Mon, 16 Feb 2026 00:38:35 +0000
Message-ID: <490879.patch.2fc960d56945@nixpkgs.nixlore.dev>
In-Reply-To: <490879@nixpkgs.nixlore.dev>
References: <490879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490879/commits/2fc960d56945b5498858dc16623256b60be2eed2
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/a-/a-keys-path/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/a-/a-keys-path/package.nix b/pkgs/by-name/a-/a-keys-path/package.nix
index f8110e3b1cb8..ef202b520e1b 100644
--- a/pkgs/by-name/a-/a-keys-path/package.nix
+++ b/pkgs/by-name/a-/a-keys-path/package.nix
@@ -93,8 +93,7 @@ stdenv.mkDerivation (finalAttrs: {
       --set-rpath ${lib.makeLibraryPath finalAttrs.buildInputs} \
       $out/share/a-keys-path/a-keys-path
 
-    mkdir -p $out/share/pixmaps
-    cp icon.png $out/share/pixmaps/a-keys-path.png
+    install -D icon.png $out/share/icons/hicolor/256x256/apps/a-keys-path.png
 
     install -Dm644 ${finalAttrs.desktopItem}/share/applications/a-keys-path.desktop \
       $out/share/applications/a-keys-path.desktop
