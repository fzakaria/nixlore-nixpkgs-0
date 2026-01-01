From: "Justin Chen" <42143810+StarryReverie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lx-music-desktop: fix build by pinning nodejs to 22
Date: Thu, 01 Jan 2026 10:37:30 +0000
Message-ID: <475851.patch.ba9e900cf361@nixpkgs.nixlore.dev>
In-Reply-To: <475851@nixpkgs.nixlore.dev>
References: <475851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475851/commits/ba9e900cf3610ad8ce2f39d872c410c8a53492db
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit efa71591dbcb26600fa09d59d3d4b6d2975a35d5)
---
 pkgs/by-name/lx/lx-music-desktop/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/lx/lx-music-desktop/package.nix b/pkgs/by-name/lx/lx-music-desktop/package.nix
index cf45e52ae796..7f18f975163a 100644
--- a/pkgs/by-name/lx/lx-music-desktop/package.nix
+++ b/pkgs/by-name/lx/lx-music-desktop/package.nix
@@ -11,6 +11,7 @@
   makeDesktopItem,
 
   electron_37,
+  nodejs_22,
   commandLineArgs ? "",
 }:
 
@@ -63,6 +64,9 @@ buildNpmPackage rec {
     copyDesktopItems
   ];
 
+  # Npm 11 (nodejs 24) can't resolve all dependencies from the prefetched cache.
+  nodejs = nodejs_22;
+
   npmDepsHash = "sha256-t6I8ch36Yh6N+qZy4/yr/gSyJ3qdyMWss5LbsagEFMQ=";
 
   makeCacheWritable = true;
