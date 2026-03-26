From: "Leonard-Orlando Jonathan Menzel" <leonard-orlando.jonathan.menzel@stud.th-luebeck.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnome-chess: add gnuchess as engine
Date: Thu, 26 Mar 2026 08:18:32 +0000
Message-ID: <503668.patch.9bc6d65dab97@nixpkgs.nixlore.dev>
In-Reply-To: <503668@nixpkgs.nixlore.dev>
References: <503668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503668/commits/9bc6d65dab97f72d415a449f476b98fbb216ec72
X-GitHub-Login: lomenzel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gn/gnome-chess/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/gn/gnome-chess/package.nix b/pkgs/by-name/gn/gnome-chess/package.nix
index c05c18d87fdc..cf53efcaf83c 100644
--- a/pkgs/by-name/gn/gnome-chess/package.nix
+++ b/pkgs/by-name/gn/gnome-chess/package.nix
@@ -18,6 +18,7 @@
   libadwaita,
   librsvg,
   pango,
+  gnuchess,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -50,6 +51,10 @@ stdenv.mkDerivation (finalAttrs: {
     pango
   ];
 
+  preFixup = ''
+    gappsWrapperArgs+=(--prefix PATH : "${lib.makeBinPath [ gnuchess ]}")
+  '';
+
   passthru = {
     updateScript = gnome.updateScript { packageName = "gnome-chess"; };
   };
