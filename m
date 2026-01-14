From: "gusjengis" <anthony.j.green@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] hyprlog: correcting use of finalAttrs
Date: Wed, 14 Jan 2026 05:24:05 +0000
Message-ID: <479935.patch.cb6fc5e43556@nixpkgs.nixlore.dev>
In-Reply-To: <479935@nixpkgs.nixlore.dev>
References: <479935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479935/commits/cb6fc5e435560235739bcfb5a5c16a4c144cc3c6
X-GitHub-Login: gusjengis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

more finalattrs tweaks
---
 pkgs/by-name/hy/hyprlog/package.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/hy/hyprlog/package.nix b/pkgs/by-name/hy/hyprlog/package.nix
index a6ec39e5f8ae..ac39416c4b3a 100644
--- a/pkgs/by-name/hy/hyprlog/package.nix
+++ b/pkgs/by-name/hy/hyprlog/package.nix
@@ -2,10 +2,9 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
-  finalAttrs,
 }:
 
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "hyprlog";
   version = "0.1.0";
 
@@ -26,4 +25,4 @@ rustPlatform.buildRustPackage rec {
     mainProgram = "hyprlog";
     platforms = lib.platforms.linux;
   };
-}
+})
