From: "sophronesis" <oleksandr.buzynnyi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ultimate-doom-builder: fix render device error by adding missing libraries to wrapper
Date: Mon, 09 Mar 2026 01:07:01 +0000
Message-ID: <498085.patch.e0f9a5b9da57@nixpkgs.nixlore.dev>
In-Reply-To: <498085@nixpkgs.nixlore.dev>
References: <498085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498085/commits/e0f9a5b9da57727fbd8beedd8d3a0e2b35e493c8
X-GitHub-Login: sophronesis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package was missing libGL, libpng, and libx11 in the LD_LIBRARY_PATH
wrapper, causing a "Fatal Windows Forms error: Could not create render
device" error when launching the application.

These libraries are already in buildInputs but were not included in the
wrapProgram call. They need to be dynamically loaded by Mono at runtime
for proper OpenGL rendering support.
---
 pkgs/by-name/ul/ultimate-doom-builder/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ul/ultimate-doom-builder/package.nix b/pkgs/by-name/ul/ultimate-doom-builder/package.nix
index 9ef1c4628385..6aba629d3472 100644
--- a/pkgs/by-name/ul/ultimate-doom-builder/package.nix
+++ b/pkgs/by-name/ul/ultimate-doom-builder/package.nix
@@ -92,9 +92,9 @@ stdenv.mkDerivation (finalAttrs: {
     substituteInPlace $out/opt/UltimateDoomBuilder/builder --replace-fail mono ${mono}/bin/mono
     substituteInPlace $out/opt/UltimateDoomBuilder/builder --replace-fail Builder.exe $out/opt/UltimateDoomBuilder/Builder.exe
 
-    # GTK is loaded dynamically by Mono at runtime
+    # GTK, OpenGL, and other libraries are loaded dynamically by Mono at runtime
     wrapProgram $out/opt/UltimateDoomBuilder/builder \
-      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ gtk2-x11 ]}"
+      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ gtk2-x11 libGL libpng libx11 ]}"
 
     ln -s $out/opt/UltimateDoomBuilder/builder $out/bin/ultimate-doom-builder
 
