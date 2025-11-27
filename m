From: "tea" <tea@teatwig.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wlr-randr: build man pages
Date: Thu, 27 Nov 2025 01:21:08 +0000
Message-ID: <465450.patch.214c0a80c802@nixpkgs.nixlore.dev>
In-Reply-To: <465450@nixpkgs.nixlore.dev>
References: <465450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465450/commits/214c0a80c8027af1d3e76b4706389e99e3ba4623
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f816f79b28566e809209212e0559cfbd7d4fdbcd)
---
 pkgs/by-name/wl/wlr-randr/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/wl/wlr-randr/package.nix b/pkgs/by-name/wl/wlr-randr/package.nix
index 95d57a5e3d83..f39ddfa2e508 100644
--- a/pkgs/by-name/wl/wlr-randr/package.nix
+++ b/pkgs/by-name/wl/wlr-randr/package.nix
@@ -5,6 +5,7 @@
   meson,
   ninja,
   pkg-config,
+  scdoc,
   wayland,
   wayland-scanner,
 }:
@@ -26,6 +27,7 @@ stdenv.mkDerivation rec {
     meson
     ninja
     pkg-config
+    scdoc
     wayland-scanner
   ];
   buildInputs = [ wayland ];
@@ -33,6 +35,11 @@ stdenv.mkDerivation rec {
     pkg-config
   ];
 
+  outputs = [
+    "out"
+    "man"
+  ];
+
   meta = with lib; {
     description = "Xrandr clone for wlroots compositors";
     homepage = "https://gitlab.freedesktop.org/emersion/wlr-randr";
