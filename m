From: "Mihai Fufezan" <mihai@fufexan.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/14] hyprtoolkit: propagate hyprgraphics
Date: Tue, 10 Nov 2026 17:52:58 +0000
Message-ID: <586289.patch.d6f72e042721@nixpkgs.nixlore.dev>
In-Reply-To: <586289@nixpkgs.nixlore.dev>
References: <586289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586289/commits/d6f72e04272139e2d1eab8f2b9d1eb449ca0b1bd
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hyprtoolkit/package.nix | 24 ++++++++----------------
 1 file changed, 8 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/hy/hyprtoolkit/package.nix b/pkgs/by-name/hy/hyprtoolkit/package.nix
index a4653b944e27..09b9f592455c 100644
--- a/pkgs/by-name/hy/hyprtoolkit/package.nix
+++ b/pkgs/by-name/hy/hyprtoolkit/package.nix
@@ -5,22 +5,16 @@
   cmake,
   pkg-config,
   hyprwayland-scanner,
-  wayland-scanner,
   abseil-cpp,
   aquamarine,
-  cairo,
   gtest,
   hyprgraphics,
   hyprlang,
   hyprutils,
   iniparser,
-  libdrm,
   libgbm,
-  libGL,
   libxkbcommon,
-  pango,
-  pixman,
-  wayland,
+  wayland-scanner,
   wayland-protocols,
 }:
 
@@ -42,23 +36,21 @@ gcc16Stdenv.mkDerivation (finalAttrs: {
     wayland-scanner
   ];
 
+  propagatedBuildInputs = [
+    aquamarine
+    hyprgraphics
+    hyprutils
+  ];
+
   buildInputs = [
     abseil-cpp
-    aquamarine
-    cairo
     gtest
-    hyprgraphics
     hyprlang
-    hyprutils
     iniparser
-    libdrm
     libgbm
-    libGL
     libxkbcommon
-    pango
-    pixman
-    wayland
     wayland-protocols
+    wayland-scanner
   ];
 
   meta = {
