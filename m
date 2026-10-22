From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/29] obs-studio: refactor, switch from rev to tag
Date: Thu, 22 Oct 2026 16:27:01 +0000
Message-ID: <577440.patch.b4c1509eca66@nixpkgs.nixlore.dev>
In-Reply-To: <577440@nixpkgs.nixlore.dev>
References: <577440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577440/commits/b4c1509eca6619a1c59f71852ef7e62c3133d026
X-GitHub-Login: ThePhoenix44
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes:
- Switch Qt dependencies to qt6.
- Replace wrapQtAppsHook with qt6.wrapQtAppsHook.
- Switch from rev -> tag

No functional changes to the build; this is a structural migration with
minor dependency modernization.

Assisted-by: Gemini 3.1 Pro
---
 pkgs/applications/video/obs-studio/default.nix | 15 ++++++---------
 pkgs/top-level/all-packages.nix                |  2 +-
 2 files changed, 7 insertions(+), 10 deletions(-)

diff --git a/pkgs/applications/video/obs-studio/default.nix b/pkgs/applications/video/obs-studio/default.nix
index 6e5a8610d5c5..69b4bb465a1f 100644
--- a/pkgs/applications/video/obs-studio/default.nix
+++ b/pkgs/applications/video/obs-studio/default.nix
@@ -18,8 +18,7 @@
   libxkbcommon,
   libpthread-stubs,
   libxdmcp,
-  qtbase,
-  qtsvg,
+  qt6,
   speex,
   libv4l,
   x264,
@@ -50,8 +49,6 @@
   cjson,
   libva,
   srt,
-  qtwayland,
-  wrapQtAppsHook,
   nlohmann_json,
   websocketpp,
   asio,
@@ -103,7 +100,7 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "obsproject";
     repo = "obs-studio";
-    rev = finalAttrs.version;
+    tag = finalAttrs.version;
     hash = "sha256-JAV3UvM89asUj6P5pD9a+6/Qfa2kFIVQqVfMOZn5MJE=";
     fetchSubmodules = true;
   };
@@ -120,7 +117,7 @@ stdenv.mkDerivation (finalAttrs: {
     ninja
     pkg-config
     wrapGAppsHook3
-    wrapQtAppsHook
+    qt6.wrapQtAppsHook
     kdePackages.extra-cmake-modules
   ]
   ++ optional scriptingSupport swig
@@ -135,8 +132,8 @@ stdenv.mkDerivation (finalAttrs: {
     libxkbcommon
     libpthread-stubs
     libxdmcp
-    qtbase
-    qtsvg
+    qt6.qtbase
+    qt6.qtsvg
     speex
     wayland
     x264
@@ -147,7 +144,7 @@ stdenv.mkDerivation (finalAttrs: {
     cjson
     libva
     srt
-    qtwayland
+    qt6.qtwayland
     nlohmann_json
     websocketpp
     asio
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f6d75db5486c..df0f698f19aa 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8863,7 +8863,7 @@ with pkgs;
 
   muchsync = callPackage ../applications/networking/mailreaders/notmuch/muchsync.nix { };
 
-  obs-studio = qt6Packages.callPackage ../applications/video/obs-studio { };
+  obs-studio = callPackage ../applications/video/obs-studio { };
 
   obs-studio-plugins = recurseIntoAttrs (
     callPackage ../applications/video/obs-studio/plugins.nix { }
