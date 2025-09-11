From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] bolt-launcher: remove unneeded cmake flag
Date: Thu, 11 Sep 2025 17:25:01 +0000
Message-ID: <442105.patch.42680e6c5139@nixpkgs.nixlore.dev>
In-Reply-To: <442105@nixpkgs.nixlore.dev>
References: <442105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442105/commits/42680e6c5139d7046e9a00a4304b55b86e968918
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/bolt-launcher/package.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/bo/bolt-launcher/package.nix b/pkgs/by-name/bo/bolt-launcher/package.nix
index 04678bd953db..95672b2c2813 100644
--- a/pkgs/by-name/bo/bolt-launcher/package.nix
+++ b/pkgs/by-name/bo/bolt-launcher/package.nix
@@ -66,10 +66,7 @@ let
       jdk17
     ];
 
-    cmakeFlags = [
-      "-G Ninja"
-    ]
-    ++ lib.optionals (stdenv.hostPlatform.isAarch64) [
+    cmakeFlags = lib.optionals (stdenv.hostPlatform.isAarch64) [
       (lib.cmakeFeature "PROJECT_ARCH" "arm64")
     ];
 
@@ -159,6 +156,6 @@ buildFHSEnv {
       iedame
     ];
     platforms = lib.platforms.linux;
-    mainProgram = "${bolt.name}";
+    mainProgram = "bolt-launcher";
   };
 }
