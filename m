From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/24] gamehub: migrate to finalAttrs
Date: Sat, 24 Jan 2026 17:15:47 +0000
Message-ID: <483404.patch.e06f2a873855@nixpkgs.nixlore.dev>
In-Reply-To: <483404@nixpkgs.nixlore.dev>
References: <483404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483404/commits/e06f2a873855d36ad64b9a0b8a6ce0b349ec65fe
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ga/gamehub/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ga/gamehub/package.nix b/pkgs/by-name/ga/gamehub/package.nix
index 0cdae05284f4..817421d5f471 100644
--- a/pkgs/by-name/ga/gamehub/package.nix
+++ b/pkgs/by-name/ga/gamehub/package.nix
@@ -20,14 +20,14 @@
   wrapGAppsHook3,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "GameHub";
   version = "0.16.3-2";
 
   src = fetchFromGitHub {
     owner = "tkashkin";
     repo = "GameHub";
-    rev = "${version}-master";
+    rev = "${finalAttrs.version}-master";
     hash = "sha256-dBGzXwDO9BvnEIcdfqlGnMzUdBqaVA96Ds0fY6eukes=";
   };
 
@@ -67,4 +67,4 @@ stdenv.mkDerivation rec {
     license = with lib.licenses; [ gpl3Only ];
     platforms = lib.platforms.linux;
   };
-}
+})
