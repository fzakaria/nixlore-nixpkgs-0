From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] uhexen2: enable structuredAttrs
Date: Sun, 01 Nov 2026 18:31:28 +0000
Message-ID: <581873.patch.887aaf6ee3b6@nixpkgs.nixlore.dev>
In-Reply-To: <581873@nixpkgs.nixlore.dev>
References: <581873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581873/commits/887aaf6ee3b6f83cfad3604071c4907bc89599a5
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/uh/uhexen2/package.nix | 32 ++++++++++++++---------------
 1 file changed, 16 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/uh/uhexen2/package.nix b/pkgs/by-name/uh/uhexen2/package.nix
index bfe2ec3750c6..3e6ccf2c99fd 100644
--- a/pkgs/by-name/uh/uhexen2/package.nix
+++ b/pkgs/by-name/uh/uhexen2/package.nix
@@ -31,19 +31,17 @@ stdenv.mkDerivation {
     xdelta
   ];
 
-  preBuild = ''
-    makeFiles=(
-        "engine/hexen2 glh2"
-        "engine/hexen2 clean"
-        "engine/hexen2 h2"
-        "engine/hexen2/server"
-        "engine/hexenworld/client glhw"
-        "engine/hexenworld/client clean"
-        "engine/hexenworld/client hw"
-        "engine/hexenworld/server"
-        "h2patch"
-    )
-  '';
+  makeFiles = [
+    "engine/hexen2 glh2"
+    "engine/hexen2 clean"
+    "engine/hexen2 h2"
+    "engine/hexen2/server"
+    "engine/hexenworld/client glhw"
+    "engine/hexenworld/client clean"
+    "engine/hexenworld/client hw"
+    "engine/hexenworld/server"
+    "h2patch"
+  ];
 
   env.NIX_CFLAGS_COMPILE = "-std=gnu17";
 
@@ -53,11 +51,11 @@ stdenv.mkDerivation {
           local flagsArray=(
             -j$NIX_BUILD_CORES
             SHELL=$SHELL
-            $makeFlags "''${makeFlagsArray[@]}"
-            $buildFlags "''${buildFlagsArray[@]}"
+            "''${makeFlags[@]}"
+            "''${buildFlags[@]}"
           )
           echoCmd 'build flags' ""''${flagsArray[@]}""
-          make  -C $makefile ""''${flagsArray[@]}""
+          make -C $makefile ""''${flagsArray[@]}""
           unset flagsArray
     done
     runHook postBuild
@@ -71,6 +69,8 @@ stdenv.mkDerivation {
     runHook postInstall
   '';
 
+  __structuredAttrs = true;
+
   meta = {
     broken = stdenv.hostPlatform.isDarwin;
     description = "Cross-platform port of Hexen II game";
