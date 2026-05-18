From: "winston" <hey@winston.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnome-desktop: mark darwin as badPlatform
Date: Mon, 18 May 2026 14:10:21 +0000
Message-ID: <521595.patch.7b3f820aec97@nixpkgs.nixlore.dev>
In-Reply-To: <521595@nixpkgs.nixlore.dev>
References: <521595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521595/commits/7b3f820aec9721a2bb879da8384858b86141caf6
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

broken since https://gitlab.gnome.org/GNOME/gnome-desktop/-/commit/c4dbe0c297d920e645d509cbc840a3de8b36321d
introduced headers not available on darwin.
---
 pkgs/by-name/gn/gnome-desktop/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/gn/gnome-desktop/package.nix b/pkgs/by-name/gn/gnome-desktop/package.nix
index 998995947ca3..9f63ac631fca 100644
--- a/pkgs/by-name/gn/gnome-desktop/package.nix
+++ b/pkgs/by-name/gn/gnome-desktop/package.nix
@@ -110,6 +110,7 @@ stdenv.mkDerivation (finalAttrs: {
       lgpl2Plus
     ];
     platforms = lib.platforms.unix;
+    badPlatforms = lib.platforms.darwin;
     teams = [ lib.teams.gnome ];
   };
 })
