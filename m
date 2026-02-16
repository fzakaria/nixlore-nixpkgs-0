From: "Markus Theil" <theil.markus@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rshim-user-space: switch to finalAttrs
Date: Mon, 16 Feb 2026 13:17:56 +0000
Message-ID: <491030.patch.9ade697fbdc6@nixpkgs.nixlore.dev>
In-Reply-To: <491030@nixpkgs.nixlore.dev>
References: <491030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491030/commits/9ade697fbdc6665101bae015cab01f43c2a8a301
X-GitHub-Login: thillux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Markus Theil <theil.markus@gmail.com>
---
 pkgs/by-name/rs/rshim-user-space/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/rs/rshim-user-space/package.nix b/pkgs/by-name/rs/rshim-user-space/package.nix
index 258185f48b2c..8a9dc794b8ab 100644
--- a/pkgs/by-name/rs/rshim-user-space/package.nix
+++ b/pkgs/by-name/rs/rshim-user-space/package.nix
@@ -23,14 +23,14 @@
   withBfbInstall ? true,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "rshim-user-space";
   version = "2.6.6";
 
   src = fetchFromGitHub {
     owner = "Mellanox";
     repo = "rshim-user-space";
-    rev = "rshim-${version}";
+    rev = "rshim-${finalAttrs.version}";
     hash = "sha256-OdrJnOm0QegQ2ex1hFSWPfwYuBnXpGeMJ2YfvNyIwTU=";
   };
 
@@ -99,4 +99,4 @@ stdenv.mkDerivation rec {
       thillux
     ];
   };
-}
+})
