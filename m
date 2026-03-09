From: "sophronesis" <oleksandr.buzynnyi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] treefmt: format ultimate-doom-builder package
Date: Mon, 09 Mar 2026 01:07:02 +0000
Message-ID: <498085.patch.3635afe7d7fd@nixpkgs.nixlore.dev>
In-Reply-To: <498085@nixpkgs.nixlore.dev>
References: <498085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498085/commits/3635afe7d7fd7f2f9fa74a973d6f195dc8fe26dc
X-GitHub-Login: sophronesis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ul/ultimate-doom-builder/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ul/ultimate-doom-builder/package.nix b/pkgs/by-name/ul/ultimate-doom-builder/package.nix
index 6aba629d3472..f9fd4de287af 100644
--- a/pkgs/by-name/ul/ultimate-doom-builder/package.nix
+++ b/pkgs/by-name/ul/ultimate-doom-builder/package.nix
@@ -94,7 +94,14 @@ stdenv.mkDerivation (finalAttrs: {
 
     # GTK, OpenGL, and other libraries are loaded dynamically by Mono at runtime
     wrapProgram $out/opt/UltimateDoomBuilder/builder \
-      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ gtk2-x11 libGL libpng libx11 ]}"
+      --prefix LD_LIBRARY_PATH : "${
+        lib.makeLibraryPath [
+          gtk2-x11
+          libGL
+          libpng
+          libx11
+        ]
+      }"
 
     ln -s $out/opt/UltimateDoomBuilder/builder $out/bin/ultimate-doom-builder
 
