From: "Bazinga9000" <bazonkidonk@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] balatro: add curl to LD_LIBRARY_PATH
Date: Sat, 07 Feb 2026 06:31:53 +0000
Message-ID: <487860.patch.f7f227913daf@nixpkgs.nixlore.dev>
In-Reply-To: <487860@nixpkgs.nixlore.dev>
References: <487860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487860/commits/f7f227913daf667b08b7218d0c658175d1c30ab7
X-GitHub-Login: appsforartists
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Resolves #464807
---
 pkgs/by-name/ba/balatro/package.nix | 18 ++++++++++++++----
 1 file changed, 14 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ba/balatro/package.nix b/pkgs/by-name/ba/balatro/package.nix
index 56e3b21a7539..bb4cf28bca89 100644
--- a/pkgs/by-name/ba/balatro/package.nix
+++ b/pkgs/by-name/ba/balatro/package.nix
@@ -4,6 +4,7 @@
   lib,
   love,
   lovely-injector,
+  curl,
   p7zip,
   copyDesktopItems,
   makeWrapper,
@@ -35,7 +36,13 @@ stdenv.mkDerivation (finalAttrs: {
     makeWrapper
   ];
 
-  buildInputs = [ love ] ++ lib.optional withMods lovely-injector;
+  buildInputs = [
+    love
+  ]
+  ++ lib.optionals withMods [
+    lovely-injector
+    curl
+  ];
 
   dontUnpack = true;
 
@@ -63,8 +70,9 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   # The `cat` bit is a hack suggested by whitelje (https://github.com/ethangreen-dev/lovely-injector/pull/66#issuecomment-2319615509)
-  # to make it so that lovely will pick up Balatro as the game name. The `LD_PRELOAD` bit is used to load lovely and it is the
-  # 'official' way of doing it.
+  # to make it so that lovely will pick up Balatro as the game name.
+  # The `LD_PRELOAD` bit is used to load lovely and it is the 'official' way of doing it.
+  # The `LD_LIBRARY_PATH` bit adds `curl` as that is the community standard backend for network-related mods on non-Windows systems
   installPhase = ''
     runHook preInstall
 
@@ -73,7 +81,9 @@ stdenv.mkDerivation (finalAttrs: {
     cat ${lib.getExe love} $patchedExe > $out/share/Balatro
     chmod +x $out/share/Balatro
 
-    makeWrapper $out/share/Balatro $out/bin/balatro ${lib.optionalString withMods "--prefix LD_PRELOAD : '${lovely-injector}/lib/liblovely.so'"}
+    makeWrapper $out/share/Balatro $out/bin/balatro ${lib.optionalString withMods ''
+      --prefix LD_PRELOAD : '${lovely-injector}/lib/liblovely.so' \
+      --prefix LD_LIBRARY_PATH : '${lib.makeLibraryPath [ curl ]}''}
 
     runHook postInstall
   '';
