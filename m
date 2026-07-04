From: "Antoine Cotten" <hello@acotten.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] cider-2: suppress substituteInPlace replace warning
Date: Sat, 04 Jul 2026 10:05:35 +0000
Message-ID: <538337.patch.d25d5184a03d@nixpkgs.nixlore.dev>
In-Reply-To: <538337@nixpkgs.nixlore.dev>
References: <538337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538337/commits/d25d5184a03dc17ce9d3dd42c21ebaffafd7e3ae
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
index 6ded6b4a5738..22a038fa3a53 100644
--- a/pkgs/by-name/ci/cider-2/package.nix
+++ b/pkgs/by-name/ci/cider-2/package.nix
@@ -72,8 +72,7 @@ stdenv.mkDerivation rec {
   postFixup = ''
     mv $out/share/applications/cider.desktop $out/share/applications/${pname}.desktop
     substituteInPlace $out/share/applications/${pname}.desktop \
-      --replace-warn 'Exec=cider' 'Exec=${pname}' \
-      --replace-warn 'Exec=/usr/lib/cider/Cider' 'Exec=${pname}'
+      --replace-fail Exec=cider Exec=${pname}
 
     install -Dm444 $out/share/pixmaps/cider.png \
       $out/share/icons/hicolor/256x256/apps/cider.png
