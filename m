From: "Charlotte Van Petegem" <charlotte@vanpetegem.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] waybar: 0.15.0 -> 0.16.0
Date: Thu, 05 Nov 2026 19:27:19 +0000
Message-ID: <583754.patch.0987880e5896@nixpkgs.nixlore.dev>
In-Reply-To: <583754@nixpkgs.nixlore.dev>
References: <583754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583754/commits/0987880e58964420e8ce164b45b5e75cefd6c7d3
X-GitHub-Login: chvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Alexays/Waybar/releases/tag/0.16.0

The libcava referenced in the project is a specific git commit, so I had to
switch from `tag` to `rev`.
---
 pkgs/by-name/wa/waybar/package.nix | 19 ++++++++++++++-----
 1 file changed, 14 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/wa/waybar/package.nix b/pkgs/by-name/wa/waybar/package.nix
index e1a58ed3d510..1acb65273987 100644
--- a/pkgs/by-name/wa/waybar/package.nix
+++ b/pkgs/by-name/wa/waybar/package.nix
@@ -25,6 +25,7 @@
   libsigcxx_2_0,
   libxkbcommon,
   meson,
+  modemmanager,
   ncurses,
   ninja,
   pipewire,
@@ -51,6 +52,7 @@
   gpsSupport ? true,
   inputSupport ? true,
   jackSupport ? true,
+  mangoSupport ? true,
   mpdSupport ? true,
   mprisSupport ? stdenv.hostPlatform.isLinux,
   niriSupport ? true,
@@ -63,8 +65,10 @@
   systemdSupport ? lib.meta.availableOn stdenv.hostPlatform systemdMinimal,
   traySupport ? true,
   udevSupport ? true,
+  umbrielSupport ? true,
   upowerSupport ? true,
   wireplumberSupport ? true,
+  wwanSupport ? true,
   withMediaPlayer ? mprisSupport && false,
   nix-update-script,
 }:
@@ -72,7 +76,8 @@
 let
   libcava =
     let
-      version = "0.10.7-beta";
+      # This comes from subprojects/libcava.wrap in the waybar sources
+      version = "8d6e963db9cd29c2b3b5a5df1e46bb65c410f9cc";
     in
     {
       inherit version;
@@ -80,20 +85,20 @@ let
       src = fetchFromGitHub {
         owner = "LukashonakV";
         repo = "cava";
-        tag = "v${version}";
-        hash = "sha256-IX1B375gTwVDRjpRfwKGuzTAZOV2pgDWzUd4bW2cTDU=";
+        rev = version;
+        hash = "sha256-tWY3D3sEVFDHJjO/enCu0lEobM1CF4vupavOHgIslnA=";
       };
     };
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "waybar";
-  version = "0.15.0";
+  version = "0.16.0";
 
   src = fetchFromGitHub {
     owner = "Alexays";
     repo = "Waybar";
     tag = finalAttrs.version;
-    hash = "sha256-49ZKgK96a9uFip+svOdnw397xcEjiftXzd9gyv1H3sU=";
+    hash = "sha256-mHBaRnquV9tSt8FuaAU9/HG7B8gditQX6p3NgwiLmMY=";
   };
 
   postUnpack = lib.optionalString cavaSupport ''
@@ -150,6 +155,7 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optional udevSupport udev
   ++ lib.optional upowerSupport upower
   ++ lib.optional wireplumberSupport wireplumber
+  ++ lib.optional wwanSupport modemmanager
   ++ lib.optional (cavaSupport || pipewireSupport) pipewire
   ++ lib.optional (!stdenv.hostPlatform.isLinux) libinotify-kqueue;
 
@@ -177,10 +183,13 @@ stdenv.mkDerivation (finalAttrs: {
       "tests" = runTests;
       "upower_glib" = upowerSupport;
       "wireplumber" = wireplumberSupport;
+      "wwan" = wwanSupport;
     })
     ++ (lib.mapAttrsToList lib.mesonBool {
       "experimental" = experimentalPatches;
+      "mango" = mangoSupport;
       "niri" = niriSupport;
+      "umbriel" = umbrielSupport;
     });
 
   env = lib.optionalAttrs systemdSupport {
