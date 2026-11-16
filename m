From: "Markus Hauck" <markus1189@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] dyalog: install APL fonts
Date: Mon, 16 Nov 2026 13:01:17 +0000
Message-ID: <589001.patch.4218f9d40e49@nixpkgs.nixlore.dev>
In-Reply-To: <589001@nixpkgs.nixlore.dev>
References: <589001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589001/commits/4218f9d40e496c3dc54793cc132506b6b29ecc92
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The upstream .deb installs its TrueType APL fonts into
/usr/share/fonts in postinst.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/dy/dyalog/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/dy/dyalog/package.nix b/pkgs/by-name/dy/dyalog/package.nix
index 7803a4f1ca1a..2550ea886b89 100644
--- a/pkgs/by-name/dy/dyalog/package.nix
+++ b/pkgs/by-name/dy/dyalog/package.nix
@@ -161,6 +161,7 @@ stdenv.mkDerivation (finalAttrs: {
   + ''
     install -Dm644 dyalog.svg -t $out/share/icons/hicolor/scalable/apps
     install -Dm644 dyalog.desktop -t $out/share/applications
+    install -Dm644 fonts/*.ttf -t $out/share/fonts/truetype
 
     for exec in "dyalog" "mapl"; do
         makeWrapper ${dyalogHome}/$exec $out/bin/$exec ${toString makeWrapperArgs}
