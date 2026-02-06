From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/68] aldo: refactor
Date: Fri, 06 Feb 2026 21:29:33 +0000
Message-ID: <487760.patch.0ffa8c780355@nixpkgs.nixlore.dev>
In-Reply-To: <487760@nixpkgs.nixlore.dev>
References: <487760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487760/commits/0ffa8c780355829c5005f1d3102600a0f2c8a359
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/al/aldo/package.nix | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/al/aldo/package.nix b/pkgs/by-name/al/aldo/package.nix
index 255a43bb12c4..19268221fe46 100644
--- a/pkgs/by-name/al/aldo/package.nix
+++ b/pkgs/by-name/al/aldo/package.nix
@@ -6,16 +6,13 @@
   autoreconfHook,
 }:
 
-let
+stdenv.mkDerivation (finalAttrs: {
   pname = "aldo";
   version = "0.7.8";
-in
-stdenv.mkDerivation {
-  inherit pname version;
 
   src = fetchgit {
     url = "git://git.savannah.gnu.org/aldo.git";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     sha256 = "0swvdq0pw1msy40qkpn1ar9kacqjyrw2azvf2fy38y0svyac8z2i";
   };
 
@@ -31,4 +28,4 @@ stdenv.mkDerivation {
     platforms = lib.platforms.linux;
     mainProgram = "aldo";
   };
-}
+})
