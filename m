From: =?utf-8?q?Dyego_Aur=C3=A9lio?= <dyegoaurelio@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] forge-mtg: fix darwin build alsa-lib is not available on darwin. fixes #457768
Date: Sun, 02 Nov 2025 15:32:58 +0000
Message-ID: <457826.patch.e3bf16ec9e0c@nixpkgs.nixlore.dev>
In-Reply-To: <457826@nixpkgs.nixlore.dev>
References: <457826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457826/commits/e3bf16ec9e0c4d72aac23a5dd494ca2764be94ec
X-GitHub-Login: dyegoaurelio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/forge-mtg/package.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/fo/forge-mtg/package.nix b/pkgs/by-name/fo/forge-mtg/package.nix
index 750be8e31532..c8f57b7ddcbb 100644
--- a/pkgs/by-name/fo/forge-mtg/package.nix
+++ b/pkgs/by-name/fo/forge-mtg/package.nix
@@ -3,6 +3,7 @@
   fetchFromGitHub,
   gnused,
   lib,
+  stdenv,
   maven,
   makeWrapper,
   openjdk,
@@ -108,10 +109,12 @@ maven.buildMavenPackage {
       PREFIX_CMD=""
       if [ "$commandToInstall" = "forge-adventure" ]; then
         PREFIX_CMD="--prefix LD_LIBRARY_PATH : ${
-          lib.makeLibraryPath [
-            libGL
-            alsa-lib
-          ]
+          lib.makeLibraryPath (
+            [
+              libGL
+            ]
+            ++ lib.optionals (lib.meta.availableOn stdenv.hostPlatform alsa-lib) [ alsa-lib ]
+          )
         }"
       fi
 
