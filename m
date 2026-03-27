From: "Aaron Andersen" <aaron@fosslib.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plymouth: add support for building without systemd
Date: Fri, 27 Mar 2026 23:16:54 +0000
Message-ID: <504245.patch.254046c72dd1@nixpkgs.nixlore.dev>
In-Reply-To: <504245@nixpkgs.nixlore.dev>
References: <504245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504245/commits/254046c72dd12bddf05b485a05494012b8514336
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pl/plymouth/package.nix | 18 ++++++++++++++++--
 1 file changed, 16 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pl/plymouth/package.nix b/pkgs/by-name/pl/plymouth/package.nix
index c9d0456f10c6..73c15366fd25 100644
--- a/pkgs/by-name/pl/plymouth/package.nix
+++ b/pkgs/by-name/pl/plymouth/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitLab,
+  fetchpatch,
   writeText,
   replaceVars,
   meson,
@@ -19,6 +20,7 @@
   systemd,
   xkeyboard-config,
   fontconfig,
+  systemdSupport ? lib.meta.availableOn stdenv.hostPlatform systemd,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -47,6 +49,13 @@ stdenv.mkDerivation (finalAttrs: {
     (replaceVars ./fix-paths.patch {
       fcmatch = "${fontconfig}/bin/fc-match";
     })
+
+    # fix build without udev, see https://gitlab.freedesktop.org/plymouth/plymouth/-/merge_requests/382 - drop on next release
+    (fetchpatch {
+      name = "fix-build-without-udev.patch";
+      url = "https://gitlab.freedesktop.org/plymouth/plymouth/-/commit/f1ce78764482699b28f60c89af1a071ea0ae13ca.patch";
+      hash = "sha256-t5xt/scO8mVwESU8pFPTSXILd0FhmG/XRZ8O/4baQB8=";
+    })
   ];
 
   strictDeps = true;
@@ -67,8 +76,10 @@ stdenv.mkDerivation (finalAttrs: {
     libpng
     libxkbcommon
     pango
-    systemd
     xkeyboard-config
+  ]
+  ++ lib.optionals systemdSupport [
+    systemd
   ];
 
   mesonFlags =
@@ -87,9 +98,12 @@ stdenv.mkDerivation (finalAttrs: {
       "-Dbackground-start-color-stop=0x000000"
       "-Dbackground-end-color-stop=0x000000"
       "-Drelease-file=/etc/os-release"
-      "-Dudev=enabled"
+      "-Dudev=${if systemdSupport then "enabled" else "disabled"}"
       "-Drunstatedir=/run"
       "-Druntime-plugins=true"
+      "-Dsystemd-integration=${lib.boolToString systemdSupport}"
+    ]
+    ++ lib.optionals systemdSupport [
       "--cross-file=${crossFile}"
     ];
 
