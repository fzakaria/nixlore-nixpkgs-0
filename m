From: "Eleina Mironia" <ellie@eleina.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bitwig-studio6: add libraries to LD_LIBRARY_PATH
Date: Tue, 01 Dec 2026 07:01:00 +0000
Message-ID: <595982.patch.857c03e743e9@nixpkgs.nixlore.dev>
In-Reply-To: <595982@nixpkgs.nixlore.dev>
References: <595982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595982/commits/857c03e743e9d4fd7bf53ff2ebf9b05e79060546
X-GitHub-Login: eleinah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/bitwig-studio6/package.nix | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bi/bitwig-studio6/package.nix b/pkgs/by-name/bi/bitwig-studio6/package.nix
index bf34a356482f..94a3ca0c155f 100644
--- a/pkgs/by-name/bi/bitwig-studio6/package.nix
+++ b/pkgs/by-name/bi/bitwig-studio6/package.nix
@@ -6,6 +6,7 @@
   cairo,
   dpkg,
   fetchurl,
+  fontconfig,
   freetype,
   gdk-pixbuf,
   glib,
@@ -57,6 +58,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
+    alsa-lib
     atk
     cairo
     freetype
@@ -83,7 +85,6 @@ stdenv.mkDerivation (finalAttrs: {
     vulkan-loader
     xcb-imdkit
     zlib
-    alsa-lib
   ];
 
   dontWrapGApps = true; # we only want $gappsWrapperArgs here
@@ -133,7 +134,14 @@ stdenv.mkDerivation (finalAttrs: {
 
       install -D ${wrapper} "$out"/bin/bitwig-studio
       wrapProgram "$out"/bin/bitwig-studio \
-        --prefix PATH : ${lib.makeBinPath [ bubblewrap ]}
+        --prefix PATH : ${lib.makeBinPath [ bubblewrap ]} \
+        --prefix LD_LIBRARY_PATH : "${
+          lib.makeLibraryPath [
+            alsa-lib
+            fontconfig
+            freetype
+          ]
+        }"
     '';
 
   passthru.updateScript =
