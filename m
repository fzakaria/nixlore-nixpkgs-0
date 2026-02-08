From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libfastjson: rename from fastJson
Date: Sun, 08 Feb 2026 12:02:54 +0000
Message-ID: <488302.patch.8b0667089884@nixpkgs.nixlore.dev>
In-Reply-To: <488302@nixpkgs.nixlore.dev>
References: <488302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488302/commits/8b0667089884fc2476fd16bf41992ddf7dd0dbf7
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The upstream repo and package is called libfastjson.
Why was this package named fastJson?
---
 pkgs/by-name/fa/fastJson/package.nix    | 29 -------------------------
 pkgs/by-name/li/libfastjson/package.nix | 29 +++++++++++++++++++++++++
 pkgs/by-name/li/liblognorm/package.nix  |  4 ++--
 pkgs/by-name/mm/mmdoc/package.nix       |  4 ++--
 pkgs/tools/system/rsyslog/default.nix   |  4 ++--
 pkgs/top-level/aliases.nix              |  1 +
 6 files changed, 36 insertions(+), 35 deletions(-)
 delete mode 100644 pkgs/by-name/fa/fastJson/package.nix
 create mode 100644 pkgs/by-name/li/libfastjson/package.nix

diff --git a/pkgs/by-name/fa/fastJson/package.nix b/pkgs/by-name/fa/fastJson/package.nix
deleted file mode 100644
index 1f86fc65caab..000000000000
--- a/pkgs/by-name/fa/fastJson/package.nix
+++ /dev/null
@@ -1,29 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  autoreconfHook,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "fastjson";
-  version = "1.2304.0";
-
-  src = fetchFromGitHub {
-    owner = "rsyslog";
-    repo = "libfastjson";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-WnM6lQjHz0n5BwWWZoDBavURokcaROXJW46RZen9vj4=";
-  };
-
-  nativeBuildInputs = [
-    autoreconfHook
-  ];
-
-  meta = {
-    description = "Fast json library for C";
-    homepage = "https://github.com/rsyslog/libfastjson";
-    license = lib.licenses.mit;
-    platforms = with lib.platforms; unix;
-  };
-})
diff --git a/pkgs/by-name/li/libfastjson/package.nix b/pkgs/by-name/li/libfastjson/package.nix
new file mode 100644
index 000000000000..be26d83e895f
--- /dev/null
+++ b/pkgs/by-name/li/libfastjson/package.nix
@@ -0,0 +1,29 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  autoreconfHook,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libfastjson";
+  version = "1.2304.0";
+
+  src = fetchFromGitHub {
+    owner = "rsyslog";
+    repo = "libfastjson";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-WnM6lQjHz0n5BwWWZoDBavURokcaROXJW46RZen9vj4=";
+  };
+
+  nativeBuildInputs = [
+    autoreconfHook
+  ];
+
+  meta = {
+    description = "Fast json library for C";
+    homepage = "https://github.com/rsyslog/libfastjson";
+    license = lib.licenses.mit;
+    platforms = with lib.platforms; unix;
+  };
+})
diff --git a/pkgs/by-name/li/liblognorm/package.nix b/pkgs/by-name/li/liblognorm/package.nix
index 9240bdb87ea3..cd59051050d5 100644
--- a/pkgs/by-name/li/liblognorm/package.nix
+++ b/pkgs/by-name/li/liblognorm/package.nix
@@ -6,7 +6,7 @@
   libestr,
   json_c,
   pcre,
-  fastJson,
+  libfastjson,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -23,7 +23,7 @@ stdenv.mkDerivation (finalAttrs: {
     libestr
     json_c
     pcre
-    fastJson
+    libfastjson
   ];
 
   configureFlags = [ "--enable-regexp" ];
diff --git a/pkgs/by-name/mm/mmdoc/package.nix b/pkgs/by-name/mm/mmdoc/package.nix
index f7945b81c88f..dd09c19978ec 100644
--- a/pkgs/by-name/mm/mmdoc/package.nix
+++ b/pkgs/by-name/mm/mmdoc/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   cmark-gfm,
   xxd,
-  fastJson,
+  libfastjson,
   libzip,
   ninja,
   meson,
@@ -31,7 +31,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     cmark-gfm
-    fastJson
+    libfastjson
     libzip
   ];
 
diff --git a/pkgs/tools/system/rsyslog/default.nix b/pkgs/tools/system/rsyslog/default.nix
index 4820a367912c..f9e2b7668110 100644
--- a/pkgs/tools/system/rsyslog/default.nix
+++ b/pkgs/tools/system/rsyslog/default.nix
@@ -8,7 +8,7 @@
   json_c,
   zlib,
   docutils,
-  fastJson,
+  libfastjson,
   withKrb5 ? true,
   libkrb5,
   withSystemd ? lib.meta.availableOn stdenv.hostPlatform systemd,
@@ -76,7 +76,7 @@ stdenv.mkDerivation rec {
   ];
 
   buildInputs = [
-    fastJson
+    libfastjson
     libestr
     json_c
     zlib
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 45239bd1f633..b2c8a40acdf7 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -629,6 +629,7 @@ mapAliases {
   eww-wayland = throw "'eww-wayland' has been renamed to/replaced by 'eww'"; # Converted to throw 2025-10-27
   f3d_egl = warnAlias "'f3d' now build with egl support by default, so `f3d_egl` is deprecated, consider using 'f3d' instead." f3d; # Added 2025-07-18
   fast-cli = throw "'fast-cli' has been removed because it was unmaintainable in nixpkgs"; # Added 2025-11-17
+  fastJson = warnAlias "'fastJson' has been renamed to 'libfastjson'" libfastjson; # Added 2026-02-08
   fastnlo_toolkit = throw "'fastnlo_toolkit' has been renamed to/replaced by 'fastnlo-toolkit'"; # Converted to throw 2025-10-27
   faustStk = throw "'faustStk' has been renamed to/replaced by 'faustPhysicalModeling'"; # Converted to throw 2025-10-27
   fbjni = throw "fbjni has been removed, as it was broken"; # Added 2025-08-25
