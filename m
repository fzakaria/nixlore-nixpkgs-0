From: "Bas van den Wollenberg" <hi@bas.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vivaldi: replace absolute path in desktop file Exec line
Date: Sat, 17 Oct 2026 15:17:19 +0000
Message-ID: <575301.patch.1b2f36e01c76@nixpkgs.nixlore.dev>
In-Reply-To: <575301@nixpkgs.nixlore.dev>
References: <575301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575301/commits/1b2f36e01c76f324c7d708a2894d9af0a8ef1687
X-GitHub-Login: brw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Modified as per https://github.com/NixOS/nixpkgs/issues/308324
---
 pkgs/by-name/vi/vivaldi/package.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/by-name/vi/vivaldi/package.nix b/pkgs/by-name/vi/vivaldi/package.nix
index efd018a5fe79..fb59a5ebfc3f 100644
--- a/pkgs/by-name/vi/vivaldi/package.nix
+++ b/pkgs/by-name/vi/vivaldi/package.nix
@@ -193,9 +193,7 @@ stdenv.mkDerivation rec {
     mkdir -p "$out/share"
     cp -r usr/share/{applications,xfce4} "$out"/share
     substituteInPlace "$out"/share/applications/*.desktop \
-      --replace-fail /usr/bin/vivaldi "$out"/bin/vivaldi
-    substituteInPlace "$out"/share/applications/*.desktop \
-      --replace-fail vivaldi-stable vivaldi
+      --replace-fail /usr/bin/vivaldi-stable vivaldi
     local d
     for d in 16 24 32 48 64 128 256; do
       mkdir -p "$out"/share/icons/hicolor/''${d}x''${d}/apps
