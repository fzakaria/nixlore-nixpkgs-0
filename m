From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] gpu-screen-recorder-ui: 1.15.1 -> 2.0.1
Date: Mon, 30 Nov 2026 03:01:45 +0000
Message-ID: <595338.patch.b9da9c8947db@nixpkgs.nixlore.dev>
In-Reply-To: <595338@nixpkgs.nixlore.dev>
References: <595338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595338/commits/b9da9c8947db5f0355b4102a273a3496f8a14944
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://git.dec05eba.com/gpu-screen-recorder-ui/commit/?id=a37ddc3ef3bf8a99b139a7534581d56c33b87ec5
---
 pkgs/by-name/gp/gpu-screen-recorder-ui/package.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gp/gpu-screen-recorder-ui/package.nix b/pkgs/by-name/gp/gpu-screen-recorder-ui/package.nix
index 1d408e98c052..03166f977439 100644
--- a/pkgs/by-name/gp/gpu-screen-recorder-ui/package.nix
+++ b/pkgs/by-name/gp/gpu-screen-recorder-ui/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   stdenv,
+  addDriverRunpath,
   dbus,
   desktop-file-utils,
   fetchgit,
@@ -12,6 +13,7 @@
   libdrm,
   libglvnd,
   libpulseaudio,
+  libva,
   libx11,
   libxcomposite,
   libxcursor,
@@ -35,7 +37,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gpu-screen-recorder-ui";
-  version = "1.15.1";
+  version = "2.0.1";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -43,11 +45,12 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchgit {
     url = "https://repo.dec05eba.com/gpu-screen-recorder-ui";
     tag = finalAttrs.version;
-    hash = "sha256-q7TBCwZCsyRfZtTGLGg785RBiBfgTxEmc28aNq91UKY=";
+    hash = "sha256-OTWMMeCdc6GvpdRdj6TDyggL+zCMa24I3e4O0wNtfwA=";
   };
 
   depsBuildBuild = [ pkg-config ];
   nativeBuildInputs = [
+    addDriverRunpath
     meson
     ninja
     pkg-config
@@ -74,6 +77,8 @@ stdenv.mkDerivation (finalAttrs: {
     pango
     libcap
     gsettings-desktop-schemas
+    gpu-screen-recorder.ffmpeg
+    libva
   ];
 
   mesonBuildType = "release";
@@ -102,6 +107,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   postFixup = ''
     patchelf --add-rpath ${lib.makeLibraryPath [ libglvnd ]} $out/bin/.gsr-ui-wrapped
+    addDriverRunpath $out/libexec/gsr-ui/gsr-video-{editor,player,thumbnailer}
   '';
 
   passthru = {
