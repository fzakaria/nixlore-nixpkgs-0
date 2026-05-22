From: "winston" <hey@winston.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gnome-desktop: mark darwin as badPlatform
Date: Fri, 22 May 2026 01:13:21 +0000
Message-ID: <522872.patch.bdb9ba47c689@nixpkgs.nixlore.dev>
In-Reply-To: <522872@nixpkgs.nixlore.dev>
References: <522872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522872/commits/bdb9ba47c689829ee909bad71d3d202f392afb0d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

broken since https://gitlab.gnome.org/GNOME/gnome-desktop/-/commit/c4dbe0c297d920e645d509cbc840a3de8b36321d
introduced headers not available on darwin.

(cherry picked from commit 7b3f820aec9721a2bb879da8384858b86141caf6)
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
