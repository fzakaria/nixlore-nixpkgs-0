From: "Antoine Cotten" <hello@acotten.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cider-2: remove superfluous package files
Date: Sat, 25 Jul 2026 16:44:55 +0000
Message-ID: <545676.patch.434529a87df3@nixpkgs.nixlore.dev>
In-Reply-To: <545676@nixpkgs.nixlore.dev>
References: <545676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545676/commits/434529a87df3c1f14b7c4cfe4ecc27b32025206e
X-GitHub-Login: antoineco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

.icns and .ico files are specific to macOS and Windows respectively.

.desktop files under lib/ are unused artifacts left over from upstream
packaging.
---
 pkgs/by-name/ci/cider-2/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ci/cider-2/package.nix b/pkgs/by-name/ci/cider-2/package.nix
index d2bc7ef0dc0e..e72e25e9dfce 100644
--- a/pkgs/by-name/ci/cider-2/package.nix
+++ b/pkgs/by-name/ci/cider-2/package.nix
@@ -79,6 +79,8 @@ stdenv.mkDerivation (finalAttrs: {
       $out/share/icons/hicolor/256x256/apps/cider-2.png
 
     rm -r $out/share/{pixmaps,lintian}
+    rm $out/lib/cider/resources/Cider{,.flatpak}.desktop
+    rm $out/lib/cider/resources/public/icon{.icns,-osx-previous.icns,.ico}
   '';
 
   passthru.updateScript = ./updater.sh;
