From: "Pascal Dietrich" <cameo007@mintux.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] librepods: 0.1.0-unstable-2025-12-07 -> 0.2.0-alpha
Date: Thu, 18 Sep 2025 21:45:36 +0000
Message-ID: <444137.patch.ee41b012c4b2@nixpkgs.nixlore.dev>
In-Reply-To: <444137@nixpkgs.nixlore.dev>
References: <444137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444137/commits/ee41b012c4b2bab6af02dd173ba58603d7012f7c
X-GitHub-Login: Cameo007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/librepods/package.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/li/librepods/package.nix b/pkgs/by-name/li/librepods/package.nix
index 796991baf99a..28f218994d7f 100644
--- a/pkgs/by-name/li/librepods/package.nix
+++ b/pkgs/by-name/li/librepods/package.nix
@@ -9,15 +9,15 @@
   lib,
 }:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "librepods";
-  version = "0.1.0-unstable-2025-12-07";
+  version = "0.2.0-alpha.2";
 
   src = fetchFromGitHub {
     owner = "kavishdevar";
     repo = "librepods";
-    rev = "0e1f784737122913c21b429810d059aadfb4479e";
-    hash = "sha256-nXEMIyQWEDMjyKGPAleqqSttznNmrdSHKT4Kr2tLHBY=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-37dLiXC+eO4f5waLKgMMpHXH1m6W54O/l2axJsnyU5M=";
   };
 
   sourceRoot = "source/linux";
@@ -41,6 +41,7 @@ stdenv.mkDerivation {
     homepage = "https://github.com/kavishdevar/librepods";
     description = "AirPods liberated from Apple's ecosystem";
     license = lib.licenses.gpl3;
+    mainProgram = "librepods";
     maintainers = [ lib.maintainers.thefossguy ];
   };
-}
+})
