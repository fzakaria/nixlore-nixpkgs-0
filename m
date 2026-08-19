From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] glycin-thumbnailer: remove redundant `shopt -s failglob`
Date: Wed, 19 Aug 2026 17:16:48 +0000
Message-ID: <554380.patch.b264f0d62bc1@nixpkgs.nixlore.dev>
In-Reply-To: <554380@nixpkgs.nixlore.dev>
References: <554380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554380/commits/b264f0d62bc1882c733b59905c693b15497e318d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's a leftover from when we didn't have `enabledLoaders` yet in
#503377.

(cherry picked from commit 64262df5c3cd5405117ac819d3770ffbd7c7b7e0)
---
 pkgs/by-name/gl/glycin-thumbnailer/package.nix | 15 ++++++---------
 1 file changed, 6 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/gl/glycin-thumbnailer/package.nix b/pkgs/by-name/gl/glycin-thumbnailer/package.nix
index f90b4dd1e43e..f35f43a68f37 100644
--- a/pkgs/by-name/gl/glycin-thumbnailer/package.nix
+++ b/pkgs/by-name/gl/glycin-thumbnailer/package.nix
@@ -55,16 +55,13 @@ stdenv.mkDerivation (finalAttrs: {
   # Thumbnailer files are in `glycin-loaders`, but we provide them in this package
   postInstall = ''
     mkdir -p $out/share/thumbnailers
-    (
-      shopt -s failglob
 
-      for loader in ${lib.concatStringsSep " " glycin-loaders.passthru.enabledLoaders}; do
-        substitute \
-          "../glycin-loaders/glycin-$loader/glycin-$loader.thumbnailer.in" \
-          "$out/share/thumbnailers/glycin-$loader.thumbnailer" \
-          --subst-var-by "BINDIR" "$out/bin"
-      done
-    )
+    for loader in ${lib.concatStringsSep " " glycin-loaders.passthru.enabledLoaders}; do
+      substitute \
+        "../glycin-loaders/glycin-$loader/glycin-$loader.thumbnailer.in" \
+        "$out/share/thumbnailers/glycin-$loader.thumbnailer" \
+        --subst-var-by "BINDIR" "$out/bin"
+    done
   '';
 
   passthru.tests = {
