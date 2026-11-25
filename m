From: "Eric Wardner" <ewardner22@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tether: 0.2.37 -> 0.3.6
Date: Wed, 25 Nov 2026 20:09:00 +0000
Message-ID: <593258.patch.9a706547d303@nixpkgs.nixlore.dev>
In-Reply-To: <593258@nixpkgs.nixlore.dev>
References: <593258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593258/commits/9a706547d3039b5293b9ea7a76d0ee3135a4f25a
X-GitHub-Login: EricWardner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/zackb/tether/releases/tag/v0.3.6
Diff: https://github.com/zackb/tether/compare/v0.2.37...v0.3.6
Assisted-by: Claude Code (Claude Fable 5.2)
---
 pkgs/by-name/te/tether/package.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/te/tether/package.nix b/pkgs/by-name/te/tether/package.nix
index 2097f0931e3c..3ed55ec00d39 100644
--- a/pkgs/by-name/te/tether/package.nix
+++ b/pkgs/by-name/te/tether/package.nix
@@ -7,6 +7,7 @@
   pkg-config,
   wrapGAppsHook3,
   avahi,
+  ffmpeg,
   gettext,
   glib,
   gtest,
@@ -14,15 +15,17 @@
   gtk3,
   libnotify,
   libsecret,
+  ncurses,
   nlohmann_json,
   openssl,
+  pipewire,
   procps,
   wayland,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "tether";
-  version = "0.2.37";
+  version = "0.3.6";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -31,7 +34,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "zackb";
     repo = "tether";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-kJ2yOyL9NPrYW8gxEBDgoPMhyt2z3sNj6Hj32QLKZW8=";
+    hash = "sha256-vdAjOi9e4L7M5RfYDuyl5ipbiEK+NU0MR30khCOucLo=";
   };
 
   postPatch = ''
@@ -48,18 +51,21 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     avahi
+    ffmpeg
     glib
     gtk-layer-shell
     gtk3
     libnotify
     libsecret
+    ncurses
     openssl
+    pipewire
     wayland
   ];
 
   cmakeFlags = [
     (lib.cmakeBool "FETCHCONTENT_FULLY_DISCONNECTED" true)
-    (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_JSON" "${nlohmann_json.src}")
+    (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_NLOHMANN_JSON" "${nlohmann_json.src}")
     (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_GOOGLETEST" "${gtest.src}")
     (lib.cmakeFeature "TETHER_VERSION" finalAttrs.version)
     (lib.cmakeFeature "CHROME_MESSAGING_DIR" "etc/chromium/native-messaging-hosts")
