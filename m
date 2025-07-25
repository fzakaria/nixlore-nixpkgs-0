From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] gtk3: clean up after `staging-next`
Date: Fri, 25 Jul 2025 18:59:08 +0000
Message-ID: <428426.patch.aaedb8d419e8@nixpkgs.nixlore.dev>
In-Reply-To: <428426@nixpkgs.nixlore.dev>
References: <428426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428426/commits/aaedb8d419e8a56a19904c787309feb505dd1791
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/gtk/3.x.nix | 12 +++---------
 1 file changed, 3 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/libraries/gtk/3.x.nix b/pkgs/development/libraries/gtk/3.x.nix
index e37a40923d1a..0b7d1209d653 100644
--- a/pkgs/development/libraries/gtk/3.x.nix
+++ b/pkgs/development/libraries/gtk/3.x.nix
@@ -130,15 +130,12 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs =
-    lib.optionals (x11Support || waylandSupport) [
-      # TODO: Reorder me on `staging`.
-      libxkbcommon
-    ]
-    ++ [
+    [
       (libepoxy.override { inherit x11Support; })
     ]
     ++ lib.optionals (x11Support || waylandSupport) [
       isocodes
+      libxkbcommon
     ]
     ++ lib.optionals trackerSupport [
       tinysparql
@@ -149,6 +146,7 @@ stdenv.mkDerivation (finalAttrs: {
     at-spi2-atk
     atk
     cairo
+    pango
     expat
     fribidi
     gdk-pixbuf
@@ -169,10 +167,6 @@ stdenv.mkDerivation (finalAttrs: {
       libXrender
     ]
   )
-  ++ [
-    # TODO: Reorder me on `staging`.
-    pango
-  ]
   ++ lib.optionals waylandSupport [
     libGL
     wayland
