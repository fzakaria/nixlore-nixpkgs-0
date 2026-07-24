From: "eztakesin" <qwquq@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] easylpac: create .app bundle on darwin
Date: Fri, 24 Jul 2026 02:45:17 +0000
Message-ID: <545100.patch.2a9fb549d9c1@nixpkgs.nixlore.dev>
In-Reply-To: <545100@nixpkgs.nixlore.dev>
References: <545100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545100/commits/2a9fb549d9c1e8f41b886c0c94a6c07e7d2c39da
X-GitHub-Login: eztakesin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The darwin build installed only bin/ + share/, so the app never showed
up in Spotlight/Launchpad and could only be launched from a terminal.
Add desktopToDarwinBundle, which turns the existing desktop item and
hicolor icons into Applications/EasyLPAC.app; the bundle executable is
the wrapGAppsHook3-wrapped launcher, so lpac stays on PATH and the GTK
environment survives a Finder launch.

Assisted-by: Claude Code (Claude Fable 5)
---
 pkgs/by-name/ea/easylpac/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/ea/easylpac/package.nix b/pkgs/by-name/ea/easylpac/package.nix
index 3157980dad45..6daf5336d351 100644
--- a/pkgs/by-name/ea/easylpac/package.nix
+++ b/pkgs/by-name/ea/easylpac/package.nix
@@ -1,11 +1,13 @@
 {
   lib,
+  stdenv,
   buildGoModule,
   fetchFromGitHub,
   pkg-config,
   wrapGAppsHook3,
   makeDesktopItem,
   copyDesktopItems,
+  desktopToDarwinBundle,
   gtk3,
   libglvnd,
   libxxf86vm,
@@ -35,6 +37,11 @@ buildGoModule rec {
     copyDesktopItems
     pkg-config
     wrapGAppsHook3
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    # Generate Applications/EasyLPAC.app from the desktop item, so the
+    # app shows up in Spotlight/Launchpad instead of being CLI-only.
+    desktopToDarwinBundle
   ];
 
   buildInputs = [
