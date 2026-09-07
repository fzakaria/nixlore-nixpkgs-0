From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gpu-screen-recorder: modernize, add version check
Date: Mon, 07 Sep 2026 23:13:15 +0000
Message-ID: <561080.patch.afb1ab0d1dff@nixpkgs.nixlore.dev>
In-Reply-To: <561080@nixpkgs.nixlore.dev>
References: <561080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561080/commits/afb1ab0d1dff5d17c707b56d7765a25430d965c3
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gp/gpu-screen-recorder/package.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gp/gpu-screen-recorder/package.nix b/pkgs/by-name/gp/gpu-screen-recorder/package.nix
index a47e25162b27..be3e7f3a8ed8 100644
--- a/pkgs/by-name/gp/gpu-screen-recorder/package.nix
+++ b/pkgs/by-name/gp/gpu-screen-recorder/package.nix
@@ -23,6 +23,7 @@
   libxrandr,
   libxfixes,
   libjpeg_turbo,
+  versionCheckHook,
   wrapperDir ? "/run/wrappers/bin",
   gitUpdater,
 }:
@@ -47,8 +48,11 @@ stdenv.mkDerivation (finalAttrs: {
     makeWrapper
     meson
     ninja
+    wayland-scanner
   ];
 
+  depsBuildBuild = [ pkg-config ];
+
   buildInputs = [
     libxcomposite
     libpulseaudio
@@ -56,7 +60,6 @@ stdenv.mkDerivation (finalAttrs: {
     ffmpeg
     pipewire
     wayland
-    wayland-scanner
     vulkan-headers
     libdrm
     libva
@@ -66,6 +69,12 @@ stdenv.mkDerivation (finalAttrs: {
     libxfixes
   ];
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
   mesonFlags = [
     # Install the upstream systemd unit
     (lib.mesonBool "systemd" true)
