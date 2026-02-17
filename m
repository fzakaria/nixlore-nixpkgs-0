From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] termius: comply with freedesktop icon specification
Date: Tue, 17 Feb 2026 10:53:07 +0000
Message-ID: <491349.patch.b27956b5d73f@nixpkgs.nixlore.dev>
In-Reply-To: <491349@nixpkgs.nixlore.dev>
References: <491349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491349/commits/b27956b5d73f56ffeb24c6aa4228b5edb7a6dc96
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/termius/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/te/termius/package.nix b/pkgs/by-name/te/termius/package.nix
index 3986fca47b99..185ef5e7660c 100644
--- a/pkgs/by-name/te/termius/package.nix
+++ b/pkgs/by-name/te/termius/package.nix
@@ -73,9 +73,9 @@ stdenv.mkDerivation rec {
     mkdir -p $out/opt/termius
     cp -r ./ $out/opt/termius
 
-    mkdir -p "$out/share/applications" "$out/share/pixmaps"
+    mkdir -p $out/share/applications
     cp "${desktopItem}/share/applications/"* "$out/share/applications"
-    cp meta/gui/icon.png $out/share/pixmaps/termius-app.png
+    install -Dm644 meta/gui/icon.png $out/share/icons/hicolor/1024x1024/termius-app.png
 
     runHook postInstall
   '';
