From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] xwayland-satellite: withSystemd should be enabled by default only on supported platforms
Date: Sat, 06 Sep 2025 20:25:51 +0000
Message-ID: <440765.patch.1073767710ba@nixpkgs.nixlore.dev>
In-Reply-To: <440765@nixpkgs.nixlore.dev>
References: <440765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440765/commits/1073767710ba864258f89f4563cf8a4de71a46ee
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Additionally add johnrtitor as maintainer.
---
 pkgs/by-name/xw/xwayland-satellite/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/xw/xwayland-satellite/package.nix b/pkgs/by-name/xw/xwayland-satellite/package.nix
index 76deb44de602..917d42f49335 100644
--- a/pkgs/by-name/xw/xwayland-satellite/package.nix
+++ b/pkgs/by-name/xw/xwayland-satellite/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   fetchFromGitHub,
   libxcb,
   makeBinaryWrapper,
@@ -8,7 +9,8 @@
   rustPlatform,
   xcb-util-cursor,
   xwayland,
-  withSystemd ? true,
+  systemd,
+  withSystemd ? lib.meta.availableOn stdenv.hostPlatform systemd,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -69,6 +71,7 @@ rustPlatform.buildRustPackage rec {
       if-loop69420
       sodiboo
       getchoo
+      johnrtitor
     ];
     mainProgram = "xwayland-satellite";
     platforms = lib.platforms.linux;
