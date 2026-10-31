From: "Aiden Schembri" <aiden.schembri.23@um.edu.mt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/16] ladybird: pin Skia 148 for release-26.05
Date: Sat, 31 Oct 2026 14:36:50 +0000
Message-ID: <581424.patch.2a5f671523a1@nixpkgs.nixlore.dev>
In-Reply-To: <581424@nixpkgs.nixlore.dev>
References: <581424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581424/commits/2a5f671523a1214486807a6dda397b8de29e6f9c
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ladybird's vcpkg baseline requires Skia 148, while release-26.05 still
packages Skia 144. Pin the required source for Ladybird and enable its
external Vulkan headers without changing Skia for other release packages.

Assisted-by: Codex (GPT-6)
---
 pkgs/by-name/la/ladybird/package.nix | 17 ++++++++++++++---
 1 file changed, 14 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/la/ladybird/package.nix b/pkgs/by-name/la/ladybird/package.nix
index 75bbd7e90ea6..b73272f7a974 100644
--- a/pkgs/by-name/la/ladybird/package.nix
+++ b/pkgs/by-name/la/ladybird/package.nix
@@ -5,6 +5,7 @@
   darwinMinVersionHook,
   cacert,
   fetchFromGitHub,
+  fetchgit,
   fetchzip,
   pdfjs,
   chromium-hsts-preload-list,
@@ -200,10 +201,20 @@ stdenv.mkDerivation (finalAttrs: {
     sdl3
     simdutf
     (skia.overrideAttrs (prev: {
+      # Use Ladybird's vcpkg baseline without updating Skia for other release packages.
+      version = "148-unstable-2026-04-14";
+      src = fetchgit {
+        url = "https://skia.googlesource.com/skia.git";
+        rev = "e7c90ecca9444fe09598f1630ab7cee2c0ee027a";
+        hash = "sha256-2+fxWqkNBStoN6l5Y3xMqkwvh69sCU6A//wz8fMnmjY=";
+      };
       # Ladybird also uses Skia's color management API directly.
-      gnFlags = prev.gnFlags ++ [
-        "extra_cflags+=[\"-DSKCMS_DLL\"]"
-      ];
+      gnFlags =
+        prev.gnFlags
+        ++ [ "extra_cflags+=[\"-DSKCMS_DLL\"]" ]
+        ++ lib.optionals stdenv.hostPlatform.isLinux [
+          "extra_cflags+=[\"-DSK_USE_EXTERNAL_VULKAN_HEADERS\"]"
+        ];
       postInstall =
         (prev.postInstall or "")
         + lib.optionalString stdenv.hostPlatform.isDarwin ''
