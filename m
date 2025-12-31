From: "Piero Mantovani La Terza" <piero@laterza.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iosevka: add missing fonts for basic distribution
Date: Wed, 31 Dec 2025 21:57:44 +0000
Message-ID: <475722.patch.2a92b7645547@nixpkgs.nixlore.dev>
In-Reply-To: <475722@nixpkgs.nixlore.dev>
References: <475722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475722/commits/2a92b7645547972c1d73880085885ae99164c8cd
X-GitHub-Login: pltrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Iosevka provides these font families in the basic set:

- Iosevka
- Iosevka Term
- Iosevka Fixed
- Iosevka Slab
- Iosevka Term Slab
- Iosevka Aile
- Iosevka Etoile

Currently, only Iosevka is being provided in this package
by default, and since it's not really suitable for
terminal emulators since it's not fixed-width, I added
_Iosevka Term_ and _Iosevka Fixed_.

Probably the other families should be added as well,
but I'm pretty new to nixpkgs packaging practices,
so I figured this is a less intrusive first contribution.
---
 pkgs/by-name/io/iosevka/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/io/iosevka/package.nix b/pkgs/by-name/io/iosevka/package.nix
index 2ce274806b4a..01c490b91de3 100644
--- a/pkgs/by-name/io/iosevka/package.nix
+++ b/pkgs/by-name/io/iosevka/package.nix
@@ -121,7 +121,7 @@ buildNpmPackage rec {
     runHook preBuild
 
     # pipe to cat to disable progress bar
-    npm run build --no-update-notifier --targets ttf::"$pname" -- --jCmd=$NIX_BUILD_CORES --verbosity=9 | cat
+    npm run build --no-update-notifier --targets ttf::"$pname" ttf::"$pname"Term ttf::"$pname"Fixed -- --jCmd=$NIX_BUILD_CORES --verbosity=9 | cat
 
     runHook postBuild
   '';
@@ -130,7 +130,9 @@ buildNpmPackage rec {
     runHook preInstall
     fontdir="$out/share/fonts/truetype"
     install -d "$fontdir"
-    install "dist/$pname/TTF"/* "$fontdir"
+    for variant in "" "Term" "Fixed"; do
+      install "dist/$pname$variant/TTF"/* "$fontdir"
+    done
     runHook postInstall
   '';
 
