From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] libsigcxx30: rename to libsigcxx_3_0
Date: Sat, 05 Sep 2026 06:20:46 +0000
Message-ID: <560126.patch.11900e5fb92e@nixpkgs.nixlore.dev>
In-Reply-To: <560126@nixpkgs.nixlore.dev>
References: <560126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560126/commits/11900e5fb92eeeb0167b1b2463ef053309f5e97f
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's more consistent with other GNOME-related package attributes with
explicit ABI version suffixes.
---
 pkgs/by-name/ca/cairomm_1_16/package.nix     | 4 ++--
 pkgs/by-name/ea/easyeffects/package.nix      | 4 ++--
 pkgs/by-name/gl/glibmm_2_68/package.nix      | 4 ++--
 pkgs/development/libraries/libsigcxx/3.0.nix | 2 +-
 pkgs/top-level/aliases.nix                   | 1 +
 pkgs/top-level/all-packages.nix              | 3 +--
 6 files changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/ca/cairomm_1_16/package.nix b/pkgs/by-name/ca/cairomm_1_16/package.nix
index 4bb542e104dd..3a4b66a57030 100644
--- a/pkgs/by-name/ca/cairomm_1_16/package.nix
+++ b/pkgs/by-name/ca/cairomm_1_16/package.nix
@@ -8,7 +8,7 @@
   pkg-config,
   cairo,
   fontconfig,
-  libsigcxx30,
+  libsigcxx_3_0,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -41,7 +41,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   propagatedBuildInputs = [
     cairo
-    libsigcxx30
+    libsigcxx_3_0
   ];
 
   mesonFlags = [
diff --git a/pkgs/by-name/ea/easyeffects/package.nix b/pkgs/by-name/ea/easyeffects/package.nix
index 871930bd2ddf..6173179118dc 100644
--- a/pkgs/by-name/ea/easyeffects/package.nix
+++ b/pkgs/by-name/ea/easyeffects/package.nix
@@ -15,7 +15,7 @@
   libbs2b,
   libebur128,
   libmysofa,
-  libsigcxx30,
+  libsigcxx_3_0,
   libsndfile,
   lilv,
   lsp-plugins,
@@ -100,7 +100,7 @@ stdenv.mkDerivation (finalAttrs: {
     libbs2b
     libebur128
     libmysofa
-    libsigcxx30
+    libsigcxx_3_0
     libsndfile
     lilv
     lv2
diff --git a/pkgs/by-name/gl/glibmm_2_68/package.nix b/pkgs/by-name/gl/glibmm_2_68/package.nix
index 50c31a228c78..9745652e0e76 100644
--- a/pkgs/by-name/gl/glibmm_2_68/package.nix
+++ b/pkgs/by-name/gl/glibmm_2_68/package.nix
@@ -5,7 +5,7 @@
   pkg-config,
   gnum4,
   glib,
-  libsigcxx30,
+  libsigcxx_3_0,
   gnome,
   meson,
   ninja,
@@ -38,7 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   propagatedBuildInputs = [
     glib
-    libsigcxx30
+    libsigcxx_3_0
   ];
 
   doCheck = false; # fails. one test needs the net, another /etc/fstab
diff --git a/pkgs/development/libraries/libsigcxx/3.0.nix b/pkgs/development/libraries/libsigcxx/3.0.nix
index 8162e731e3da..5f8d78897419 100644
--- a/pkgs/development/libraries/libsigcxx/3.0.nix
+++ b/pkgs/development/libraries/libsigcxx/3.0.nix
@@ -35,7 +35,7 @@ stdenv.mkDerivation (finalAttrs: {
   passthru = {
     updateScript = gnome.updateScript {
       packageName = "libsigc++";
-      attrPath = "libsigcxx30";
+      attrPath = "libsigcxx_3_0";
       versionPolicy = "odd-unstable";
     };
   };
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 1c7b3ef456f3..81e2fc06e840 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1397,6 +1397,7 @@ mapAliases {
   librewolf-wayland = throw "'librewolf-wayland' has been renamed to/replaced by 'librewolf'"; # Converted to throw 2025-10-27
   librtlsdr = throw "'librtlsdr' has been renamed to/replaced by 'rtl-sdr'"; # Converted to throw 2025-10-27
   libsForQt515 = throw "'libsForQt515' has been renamed to/replaced by 'libsForQt5'"; # Converted to throw 2025-10-27
+  libsigcxx30 = throw "'libsigcxx30' has been renamed to 'libsigcxx_3_0'"; # Added 2026-09-05
   libsigcxx = throw "'libsigcxx' attribute has been removed from nixpkgs. Use a 'libsigcxx_*' attribute with an explicit ABI version instead."; # Added 2026-09-05
   libSM = libsm; # Added 2026-02-04
   libsmartcols = warnAlias "'util-linux' should be used instead of 'libsmartcols'" util-linux; # Added 2025-09-03
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 118df95e2d64..96c9f9e8de6e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6048,8 +6048,7 @@ with pkgs;
     ;
 
   libsigcxx_2_0 = callPackage ../development/libraries/libsigcxx/2.0.nix { };
-
-  libsigcxx30 = callPackage ../development/libraries/libsigcxx/3.0.nix { };
+  libsigcxx_3_0 = callPackage ../development/libraries/libsigcxx/3.0.nix { };
 
   libtorrent-rasterbar = libtorrent-rasterbar-2_0_x;
 
