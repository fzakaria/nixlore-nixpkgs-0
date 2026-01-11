From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libnotify: 0.8.7 -> 0.8.8
Date: Sun, 11 Jan 2026 06:30:10 +0000
Message-ID: <478938.patch.4285bb79878d@nixpkgs.nixlore.dev>
In-Reply-To: <478938@nixpkgs.nixlore.dev>
References: <478938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478938/commits/4285bb79878db26993a4190edca83772ae3e38b3
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://gitlab.gnome.org/GNOME/libnotify/-/blob/0.8.8/NEWS?ref_type=tags
---
 pkgs/by-name/li/libnotify/package.nix | 14 ++------------
 1 file changed, 2 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/li/libnotify/package.nix b/pkgs/by-name/li/libnotify/package.nix
index 757dcaabdc0d..bc0d5fb55d7a 100644
--- a/pkgs/by-name/li/libnotify/package.nix
+++ b/pkgs/by-name/li/libnotify/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchurl,
-  fetchpatch,
   meson,
   ninja,
   pkg-config,
@@ -20,7 +19,7 @@
 
 stdenv.mkDerivation rec {
   pname = "libnotify";
-  version = "0.8.7";
+  version = "0.8.8";
 
   outputs = [
     "out"
@@ -30,18 +29,9 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "mirror://gnome/sources/${pname}/${lib.versions.majorMinor version}/${pname}-${version}.tar.xz";
-    hash = "sha256-S+FSAuxBhPzhrBWZfs5VMNK+Mv6Vc4da6xDjtXOFh0g=";
+    hash = "sha256-I0IO9hncLLWuutYT9II6L6QcB+Wh0FYo1A9uxLNb/d0=";
   };
 
-  patches = [
-    # build: Do not use GDesktopAppInfo if not available
-    # https://gitlab.gnome.org/GNOME/libnotify/-/issues/62
-    (fetchpatch {
-      url = "https://gitlab.gnome.org/GNOME/libnotify/-/commit/13de65ad2a76255ffde5d6da91d246cd7226583b.patch";
-      hash = "sha256-a1wiUQnrncPqL2OTY1sUWyvVcoI54bXPvkIkZAcC6kI=";
-    })
-  ];
-
   mesonFlags = [
     # disable tests as we don't need to depend on GTK 4
     "-Dtests=false"
