From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] waybar: 0.15.0 -> 0.16.0
Date: Fri, 06 Nov 2026 14:12:44 +0000
Message-ID: <584030.patch.72234195dfaa@nixpkgs.nixlore.dev>
In-Reply-To: <584030@nixpkgs.nixlore.dev>
References: <584030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584030/commits/72234195dfaadb2e3fc3024c2df7aa2f2580bf07
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Alexays/Waybar/compare/0.15.0...0.16.0

Changelog: https://github.com/alexays/waybar/releases/tag/0.16.0
---
 pkgs/by-name/wa/waybar/package.nix | 43 +++++++++++++++++++-----------
 1 file changed, 27 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/wa/waybar/package.nix b/pkgs/by-name/wa/waybar/package.nix
index e1a58ed3d510..c60a60ec0fc6 100644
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
@@ -62,47 +64,52 @@
   sndioSupport ? true,
   systemdSupport ? lib.meta.availableOn stdenv.hostPlatform systemdMinimal,
   traySupport ? true,
+  umbrielSupport ? true,
   udevSupport ? true,
   upowerSupport ? true,
   wireplumberSupport ? true,
+  wwanSupport ? true,
   withMediaPlayer ? mprisSupport && false,
   nix-update-script,
 }:
 
 let
-  libcava =
-    let
-      version = "0.10.7-beta";
-    in
-    {
-      inherit version;
-
-      src = fetchFromGitHub {
-        owner = "LukashonakV";
-        repo = "cava";
-        tag = "v${version}";
-        hash = "sha256-IX1B375gTwVDRjpRfwKGuzTAZOV2pgDWzUd4bW2cTDU=";
-      };
+  # Must match subprojects/libcava.wrap, which expects the source in subprojects/cava-<rev>
+  libcava = rec {
+    rev = "8d6e963db9cd29c2b3b5a5df1e46bb65c410f9cc";
+    src = fetchFromGitHub {
+      owner = "LukashonakV";
+      repo = "cava";
+      inherit rev;
+      hash = "sha256-tWY3D3sEVFDHJjO/enCu0lEobM1CF4vupavOHgIslnA=";
     };
+  };
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "waybar";
-  version = "0.15.0";
+  version = "0.16.0";
+
+  __structuredAttrs = true;
+  strictDeps = true;
 
   src = fetchFromGitHub {
     owner = "Alexays";
     repo = "Waybar";
     tag = finalAttrs.version;
-    hash = "sha256-49ZKgK96a9uFip+svOdnw397xcEjiftXzd9gyv1H3sU=";
+    hash = "sha256-mHBaRnquV9tSt8FuaAU9/HG7B8gditQX6p3NgwiLmMY=";
   };
 
   postUnpack = lib.optionalString cavaSupport ''
     pushd "$sourceRoot"
-    cp -R --no-preserve=mode,ownership ${libcava.src} subprojects/cava-${libcava.version}
+    cp -R --no-preserve=mode,ownership ${libcava.src} subprojects/cava-${libcava.rev}
     patchShebangs .
     popd
   '';
 
+  depsBuildBuild = [
+    pkg-config
+  ];
+
   nativeBuildInputs = [
     meson
     ninja
@@ -150,6 +157,7 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optional udevSupport udev
   ++ lib.optional upowerSupport upower
   ++ lib.optional wireplumberSupport wireplumber
+  ++ lib.optional wwanSupport modemmanager
   ++ lib.optional (cavaSupport || pipewireSupport) pipewire
   ++ lib.optional (!stdenv.hostPlatform.isLinux) libinotify-kqueue;
 
@@ -177,10 +185,13 @@ stdenv.mkDerivation (finalAttrs: {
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
