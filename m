From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 34/43] pokefinder: install AppStream metainfo
Date: Tue, 27 Oct 2026 09:19:56 +0000
Message-ID: <579597.patch.84d18ffa11b5@nixpkgs.nixlore.dev>
In-Reply-To: <579597@nixpkgs.nixlore.dev>
References: <579597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579597/commits/84d18ffa11b5bb9783fe43d41a6bb557b0c12a33
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude:claude-opus-5-5
---
 pkgs/by-name/po/pokefinder/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/po/pokefinder/package.nix b/pkgs/by-name/po/pokefinder/package.nix
index 3aaabf75cbef..2d81c6a0dafb 100644
--- a/pkgs/by-name/po/pokefinder/package.nix
+++ b/pkgs/by-name/po/pokefinder/package.nix
@@ -63,6 +63,7 @@ stdenv.mkDerivation (finalAttrs: {
   + lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
     install -D PokeFinder $out/bin/PokeFinder
     icoFileToHiColorTheme $src/Form/Images/pokefinder.ico pokefinder $out
+    install -Dm644 $src/Form/io.github.admiral_fish.pokefinder.appdata.xml -t $out/share/metainfo
   ''
   + ''
     runHook postInstall
