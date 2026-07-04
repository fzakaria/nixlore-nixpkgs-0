From: "Antoine Cotten" <hello@acotten.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cider-2: suppress substituteInPlace replace warning
Date: Sat, 04 Jul 2026 09:48:03 +0000
Message-ID: <538334.patch.5939f3e40abb@nixpkgs.nixlore.dev>
In-Reply-To: <538334@nixpkgs.nixlore.dev>
References: <538334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538334/commits/5939f3e40abb5d9b59c71540c4facd31e8c93eb7
X-GitHub-Login: antoineco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Suppresses the warning
  pattern Exec=/usr/lib/cider/Cider doesn't match anything in file

Use an absolute path as Exec replacement.
Be strict and fail the build on error.
---
 pkgs/by-name/ci/cider-2/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/ci/cider-2/package.nix b/pkgs/by-name/ci/cider-2/package.nix
index c30678890e5a..17d0be5e667e 100644
--- a/pkgs/by-name/ci/cider-2/package.nix
+++ b/pkgs/by-name/ci/cider-2/package.nix
@@ -77,8 +77,7 @@ stdenv.mkDerivation rec {
 
     mv $out/share/applications/cider.desktop $out/share/applications/${pname}.desktop
     substituteInPlace $out/share/applications/${pname}.desktop \
-      --replace-warn 'Exec=cider' 'Exec=${pname}' \
-      --replace-warn 'Exec=/usr/lib/cider/Cider' 'Exec=${pname}'
+      --replace-fail 'Exec=cider' "Exec=$out/bin/${pname}"
 
     install -Dm444 $out/share/pixmaps/cider.png \
       $out/share/icons/hicolor/256x256/apps/cider.png
