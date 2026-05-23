From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] xreader: switch to finalAttrs pattern
Date: Sat, 23 May 2026 11:32:15 +0000
Message-ID: <523321.patch.ac0919c2d500@nixpkgs.nixlore.dev>
In-Reply-To: <523321@nixpkgs.nixlore.dev>
References: <523321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523321/commits/ac0919c2d5000d3059b6ba2b4a5610c815d752a6
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Needed for the next commit to apply.

Not-cherry-picked-because: nixpkgs PR 483882 did the treewide change in a single commit.
---
 pkgs/by-name/xr/xreader/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/xr/xreader/package.nix b/pkgs/by-name/xr/xreader/package.nix
index bb7920ef4133..569b342d7bf4 100644
--- a/pkgs/by-name/xr/xreader/package.nix
+++ b/pkgs/by-name/xr/xreader/package.nix
@@ -35,14 +35,14 @@
   ],
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "xreader";
   version = "4.6.3";
 
   src = fetchFromGitHub {
     owner = "linuxmint";
     repo = "xreader";
-    rev = version;
+    rev = finalAttrs.version;
     hash = "sha256-lVJFNOiayAai/Lg4tl8lNaK5fdTlZ0ptzstUzciH1mA=";
   };
 
@@ -92,4 +92,4 @@ document formats like PDF and Postscript";
     platforms = lib.platforms.linux;
     teams = [ lib.teams.cinnamon ];
   };
-}
+})
