From: =?utf-8?q?Daniel_=C8=98erb=C4=83nescu?= <daniel@serbanescu.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] headlines: 0.7.2 -> 0.8.0
Date: Sun, 01 Nov 2026 21:40:28 +0000
Message-ID: <581954.patch.9fb8685c75f0@nixpkgs.nixlore.dev>
In-Reply-To: <581954@nixpkgs.nixlore.dev>
References: <581954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581954/commits/9fb8685c75f0297da5643d18a06719c3ae4711ba
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream changed its dependencies in this release:

- Add webkitgtk_6_0 and libsoup_3, which are now required. YouTube videos
  now play through a WebKit view.
- Add glib for glib-compile-resources, and glib-networking so that libsoup
  has a TLS backend at runtime. Without it the app shows a blank page with
  "TLS support is not available".
- Remove youtube-dl and ffmpeg from the wrapper PATH, as the source no
  longer calls them. youtube-dl is also marked insecure, which prevented
  the package from evaluating.
- Remove the unused libmicrohttpd, curl, boost, websocketpp and gtkmm4.
  gtkmm is now only included on Windows.
- Set DIST_BUILD, as upstream's build instructions do. Without it, a failed
  ASSERT raises SIGINT.

Assisted-by: Claude Opus 5.5

Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
---
 pkgs/by-name/he/headlines/package.nix | 34 ++++++++++-----------------
 1 file changed, 13 insertions(+), 21 deletions(-)

diff --git a/pkgs/by-name/he/headlines/package.nix b/pkgs/by-name/he/headlines/package.nix
index 46fb7bc3f323..20c91001a0a5 100644
--- a/pkgs/by-name/he/headlines/package.nix
+++ b/pkgs/by-name/he/headlines/package.nix
@@ -2,53 +2,49 @@
   lib,
   stdenv,
   cmake,
+  glib,
+  glib-networking,
   pkg-config,
-  libmicrohttpd,
-  curl,
   openssl,
   jsoncpp,
   libxml2,
   gst_all_1,
-  boost,
-  websocketpp,
   libadwaita,
-  gtkmm4,
   libsecret,
+  libsoup_3,
+  webkitgtk_6_0,
   fetchFromGitLab,
   wrapGAppsHook4,
   xdg-utils,
-  youtube-dl,
-  ffmpeg,
 }:
 
 stdenv.mkDerivation rec {
   pname = "headlines";
-  version = "0.7.2";
+  version = "0.8.0";
 
   src = fetchFromGitLab {
     owner = "caveman250";
     repo = "Headlines";
     rev = version;
-    hash = "sha256-wamow0UozX5ecKbXWOgsWCerInL4J0gK0+Muf+eoO9k=";
+    hash = "sha256-zXGIGbqeljq3rN1p8MxAjqmxmGf95uPAlcFr3QOy3oE=";
   };
 
   nativeBuildInputs = [
     cmake
+    glib
     pkg-config
     wrapGAppsHook4
   ];
 
   buildInputs = [
-    libmicrohttpd
-    curl
+    glib-networking
     openssl
     jsoncpp
     libxml2
-    boost
-    websocketpp
     libadwaita
-    gtkmm4
     libsecret
+    libsoup_3
+    webkitgtk_6_0
   ]
   ++ (with gst_all_1; [
     gstreamer
@@ -58,15 +54,11 @@ stdenv.mkDerivation rec {
     gst-plugins-bad
   ]);
 
+  cmakeFlags = [ (lib.cmakeBool "DIST_BUILD" true) ];
+
   preFixup = ''
     gappsWrapperArgs+=(
-      --prefix PATH : "${
-        lib.makeBinPath [
-          xdg-utils
-          youtube-dl
-          ffmpeg
-        ]
-      }"
+      --prefix PATH : "${lib.makeBinPath [ xdg-utils ]}"
     )
   '';
 
