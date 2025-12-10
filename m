From: "Shelvacu" <git@shelvacu.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libbluray-full: alias to libbluray
Date: Wed, 10 Dec 2025 10:24:25 +0000
Message-ID: <469552.patch.4f279d104fb4@nixpkgs.nixlore.dev>
In-Reply-To: <469552@nixpkgs.nixlore.dev>
References: <469552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469552/commits/4f279d104fb48f39f03ddd2bd62fad34a6c015ca
X-GitHub-Login: shelvacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libluray now has all features enabled by default (see parent commit), so libbluray-full is no longer needed.
---
 pkgs/by-name/li/libbluray-full/package.nix | 6 ------
 pkgs/by-name/li/libbluray/package.nix      | 8 --------
 pkgs/by-name/vl/vlc/package.nix            | 4 ++--
 pkgs/top-level/aliases.nix                 | 1 +
 4 files changed, 3 insertions(+), 16 deletions(-)
 delete mode 100644 pkgs/by-name/li/libbluray-full/package.nix

diff --git a/pkgs/by-name/li/libbluray-full/package.nix b/pkgs/by-name/li/libbluray-full/package.nix
deleted file mode 100644
index 5a09f78f35d0..000000000000
--- a/pkgs/by-name/li/libbluray-full/package.nix
+++ /dev/null
@@ -1,6 +0,0 @@
-{ libbluray }:
-libbluray.override {
-  withAACS = true;
-  withBDplus = true;
-  withJava = true;
-}
diff --git a/pkgs/by-name/li/libbluray/package.nix b/pkgs/by-name/li/libbluray/package.nix
index 69cb3aa24e74..cb227b8b1fa2 100644
--- a/pkgs/by-name/li/libbluray/package.nix
+++ b/pkgs/by-name/li/libbluray/package.nix
@@ -18,7 +18,6 @@
   libxml2,
   withFonts ? true,
   freetype,
-  libbluray-full, # Used for tests
 }:
 
 # Info on how to use:
@@ -77,11 +76,4 @@ stdenv.mkDerivation rec {
     maintainers = [ lib.maintainers.amarshall ];
     platforms = lib.platforms.unix;
   };
-
-  passthru = {
-    tests = {
-      # Verify the "full" package when verifying changes to this package
-      inherit libbluray-full;
-    };
-  };
 }
diff --git a/pkgs/by-name/vl/vlc/package.nix b/pkgs/by-name/vl/vlc/package.nix
index 94af6b973cc7..3880b90314b7 100644
--- a/pkgs/by-name/vl/vlc/package.nix
+++ b/pkgs/by-name/vl/vlc/package.nix
@@ -27,7 +27,7 @@
   libXpm,
   libarchive,
   libass,
-  libbluray-full,
+  libbluray,
   libcaca,
   libcddb,
   libdc1394,
@@ -153,7 +153,7 @@ stdenv.mkDerivation (finalAttrs: {
     libSM
     libarchive
     libass
-    libbluray-full
+    libbluray
     libcaca
     libcddb
     libdc1394
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 29f658b05812..16bda7e837e5 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -865,6 +865,7 @@ mapAliases {
   libayatana-appindicator-gtk3 = throw "'libayatana-appindicator-gtk3' has been renamed to/replaced by 'libayatana-appindicator'"; # Converted to throw 2025-10-27
   libayatana-indicator-gtk3 = throw "'libayatana-indicator-gtk3' has been renamed to/replaced by 'libayatana-indicator'"; # Converted to throw 2025-10-27
   libbencodetools = throw "'libbencodetools' has been renamed to/replaced by 'bencodetools'"; # Converted to throw 2025-10-27
+  libbluray-full = libbluray; # Added 2026-01-08
   libbpf_1 = throw "'libbpf_1' has been renamed to/replaced by 'libbpf'"; # Converted to throw 2025-10-27
   libbson = throw "'libbson' has been renamed to/replaced by 'mongoc'"; # Converted to throw 2025-10-27
   libcef = throw "'libcef' has been removed, as no packages depend on it"; # Added 2025-11-06
