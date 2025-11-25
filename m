From: "tea" <tea@teatwig.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wlr-randr: build man pages
Date: Tue, 25 Nov 2025 21:07:57 +0000
Message-ID: <465061.patch.f816f79b2856@nixpkgs.nixlore.dev>
In-Reply-To: <465061@nixpkgs.nixlore.dev>
References: <465061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465061/commits/f816f79b28566e809209212e0559cfbd7d4fdbcd
X-GitHub-Login: teatwig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
