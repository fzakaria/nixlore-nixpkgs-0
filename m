From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] glycin-thumbnailer: add package test for building with all loaders
Date: Wed, 25 Mar 2026 13:40:02 +0000
Message-ID: <503377.patch.c7cd5a89bbae@nixpkgs.nixlore.dev>
In-Reply-To: <503377@nixpkgs.nixlore.dev>
References: <503377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503377/commits/c7cd5a89bbae17e0149e09b1a09ebddcaffee3eb
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gl/glycin-thumbnailer/package.nix | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gl/glycin-thumbnailer/package.nix b/pkgs/by-name/gl/glycin-thumbnailer/package.nix
index 71587b42237e..0782d55ddd1b 100644
--- a/pkgs/by-name/gl/glycin-thumbnailer/package.nix
+++ b/pkgs/by-name/gl/glycin-thumbnailer/package.nix
@@ -6,6 +6,7 @@
   fontconfig,
   glib,
   glycin-loaders,
+  glycin-thumbnailer,
   libglycin,
   libseccomp,
   meson,
@@ -66,7 +67,20 @@ stdenv.mkDerivation (finalAttrs: {
     )
   '';
 
-  passthru.tests.thumbnailer = callPackage ./tests.nix { };
+  passthru.tests = {
+    all-loaders = glycin-thumbnailer.override {
+      glycin-loaders = glycin-loaders.override {
+        enabledLoaders = [
+          "heif"
+          "image-rs"
+          "jxl"
+          "raw"
+          "svg"
+        ];
+      };
+    };
+    thumbnailer = callPackage ./tests.nix { };
+  };
 
   meta = {
     description = "Glycin thumbnailers for several formats";
