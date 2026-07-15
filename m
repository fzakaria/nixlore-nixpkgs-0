From: "Tyce Herrman" <Tyce.Herrman@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] stats: require module config plists
Date: Wed, 15 Jul 2026 21:24:05 +0000
Message-ID: <542371.patch.dc807d76127a@nixpkgs.nixlore.dev>
In-Reply-To: <542371@nixpkgs.nixlore.dev>
References: <542371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542371/commits/dc807d76127a4fd5db20b08054c673d0f5d7feab
X-GitHub-Login: TyceHerrman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stats/package.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/by-name/st/stats/package.nix b/pkgs/by-name/st/stats/package.nix
index 7da4f98ecb12..e66469b5ba07 100644
--- a/pkgs/by-name/st/stats/package.nix
+++ b/pkgs/by-name/st/stats/package.nix
@@ -309,9 +309,7 @@ stdenv.mkDerivation (finalAttrs: {
 
     # Copy module config plists into each framework's Resources
     for mod in ${lib.concatStringsSep " " modules}; do
-      if [ -f "Modules/$mod/config.plist" ]; then
-        cp "Modules/$mod/config.plist" "$app/Contents/Frameworks/$mod.framework/Resources/config.plist"
-      fi
+      cp "Modules/$mod/config.plist" "$app/Contents/Frameworks/$mod.framework/Resources/config.plist"
     done
 
     makeWrapper "$app/Contents/MacOS/Stats" "$out/bin/stats"
