From: "Franz Pletz" <fpletz@fnordicwalking.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flashrom: 1.5.1 -> 1.6.0
Date: Thu, 31 Jul 2025 14:26:07 +0000
Message-ID: <429861.patch.63ae28d2c8de@nixpkgs.nixlore.dev>
In-Reply-To: <429861@nixpkgs.nixlore.dev>
References: <429861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429861/commits/63ae28d2c8de50d6226b7495360df5e60b99e198
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flashrom/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fl/flashrom/package.nix b/pkgs/by-name/fl/flashrom/package.nix
index 05c5693cf458..69c794381a9a 100644
--- a/pkgs/by-name/fl/flashrom/package.nix
+++ b/pkgs/by-name/fl/flashrom/package.nix
@@ -18,11 +18,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "flashrom";
-  version = "1.5.1";
+  version = "1.6.0";
 
   src = fetchurl {
     url = "https://download.flashrom.org/releases/flashrom-v${finalAttrs.version}.tar.xz";
-    hash = "sha256-H5NLB27UnqziA2Vewkn8eGGmuOh/5K73MuR7bkhbYpM=";
+    hash = "sha256-i52zmH35tfyB5wGJ0BeQXdX2vh4UEDR/Imh6ttTJRCM=";
   };
 
   patches = [
@@ -59,6 +59,7 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.mesonOption "programmer" "auto")
     (lib.mesonEnable "man-pages" true)
     (lib.mesonEnable "tests" (!stdenv.buildPlatform.isDarwin))
+    (lib.mesonEnable "generate_authors_list" false)
   ];
 
   doCheck = !stdenv.hostPlatform.isDarwin;
