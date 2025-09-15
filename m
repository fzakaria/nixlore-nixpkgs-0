From: "weird" <weirdrock@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bluej: fix illegal import
Date: Mon, 15 Sep 2025 13:02:09 +0000
Message-ID: <443155.patch.097a8db79aee@nixpkgs.nixlore.dev>
In-Reply-To: <443155@nixpkgs.nixlore.dev>
References: <443155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443155/commits/097a8db79aeea10ca8666885e0ebfd4e7e345e9b
X-GitHub-Login: weirdrock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/bluej/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/bl/bluej/package.nix b/pkgs/by-name/bl/bluej/package.nix
index e4a97dbe2d0a..b5fa9f683711 100644
--- a/pkgs/by-name/bl/bluej/package.nix
+++ b/pkgs/by-name/bl/bluej/package.nix
@@ -86,6 +86,7 @@ stdenv.mkDerivation (finalAttrs: {
       --suffix XDG_DATA_DIRS : ${gtk3}/share/gsettings-schemas/${gtk3.name}/ \
       --add-flags "-Dawt.useSystemAAFontSettings=on \
                    --add-opens javafx.graphics/com.sun.glass.ui=ALL-UNNAMED \
+                   --add-opens javafx.graphics/com.sun.javafx.scene.input=ALL-UNNAMED \
                    -cp $out/lib/bluej/boot.jar bluej.Boot"
 
     runHook postInstall
