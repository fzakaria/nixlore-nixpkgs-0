From: "Mikael Voss" <mvs@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] alsa-utils: use finalAttrs pattern
Date: Fri, 25 Jul 2025 12:49:43 +0000
Message-ID: <428312.patch.da26ba9b86b3@nixpkgs.nixlore.dev>
In-Reply-To: <428312@nixpkgs.nixlore.dev>
References: <428312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428312/commits/da26ba9b86b3dd2296fcb66132e9043f5ecac4f0
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/alsa-utils/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/al/alsa-utils/package.nix b/pkgs/by-name/al/alsa-utils/package.nix
index 436ab9438579..732c92947fd2 100644
--- a/pkgs/by-name/al/alsa-utils/package.nix
+++ b/pkgs/by-name/al/alsa-utils/package.nix
@@ -28,12 +28,12 @@ let
     paths = map (path: "${path}/lib/alsa-lib") plugin-packages;
   };
 in
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "alsa-utils";
   version = "1.2.13";
 
   src = fetchurl {
-    url = "mirror://alsa/utils/alsa-utils-${version}.tar.bz2";
+    url = "mirror://alsa/utils/alsa-utils-${finalAttrs.version}.tar.bz2";
     hash = "sha256-FwKmsc35uj6ZbsvB3c+RceaAj1lh1QPQ8n6A7hYvHao=";
   };
 
@@ -89,4 +89,4 @@ stdenv.mkDerivation rec {
     platforms = platforms.linux;
     maintainers = [ ];
   };
-}
+})
