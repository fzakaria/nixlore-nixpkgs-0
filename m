From: "Antoine Cotten" <hello@acotten.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cider-2: rename icon to match app name
Date: Sat, 25 Jul 2026 16:44:54 +0000
Message-ID: <545676.patch.0f9921d77e43@nixpkgs.nixlore.dev>
In-Reply-To: <545676@nixpkgs.nixlore.dev>
References: <545676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545676/commits/0f9921d77e43879f85be723cac74abc859bc887e
X-GitHub-Login: antoineco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the same reason that this package uses the app name 'cider-2': it
prevents a naming conflict with the 'cider' package.
---
 pkgs/by-name/ci/cider-2/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ci/cider-2/package.nix b/pkgs/by-name/ci/cider-2/package.nix
index 501fd5abebf6..d2bc7ef0dc0e 100644
--- a/pkgs/by-name/ci/cider-2/package.nix
+++ b/pkgs/by-name/ci/cider-2/package.nix
@@ -72,10 +72,11 @@ stdenv.mkDerivation (finalAttrs: {
   postFixup = ''
     mv $out/share/applications/cider.desktop $out/share/applications/cider-2.desktop
     substituteInPlace $out/share/applications/cider-2.desktop \
-      --replace-fail Exec=cider Exec=cider-2
+      --replace-fail Exec=cider Exec=cider-2 \
+      --replace-fail Icon=cider Icon=cider-2
 
     install -Dm444 $out/share/pixmaps/cider.png \
-      $out/share/icons/hicolor/256x256/apps/cider.png
+      $out/share/icons/hicolor/256x256/apps/cider-2.png
 
     rm -r $out/share/{pixmaps,lintian}
   '';
