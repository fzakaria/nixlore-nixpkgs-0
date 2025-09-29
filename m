From: "John Chadwick" <john@jchw.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fltk14: add libdecor to buildInputs
Date: Mon, 29 Sep 2025 21:09:04 +0000
Message-ID: <447303.patch.41c43b7c2142@nixpkgs.nixlore.dev>
In-Reply-To: <447303@nixpkgs.nixlore.dev>
References: <447303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447303/commits/41c43b7c21427e0a86991ecfbd26383e78f15af9
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FLTK_USE_SYSTEM_LIBDECOR is set, but it is not adhered to because libdecor is
not provided in the build environment. This causes FLTK to use bundled libdecor,
which causes an unexpected link-time dependency on GTK+3, which causes a lot of
issues.

Fix this by adding libdecor to the build environment.
---
 pkgs/development/libraries/fltk/1.4.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/fltk/1.4.nix b/pkgs/development/libraries/fltk/1.4.nix
index ff8f8734926b..b6da2c585748 100644
--- a/pkgs/development/libraries/fltk/1.4.nix
+++ b/pkgs/development/libraries/fltk/1.4.nix
@@ -41,6 +41,7 @@
   wayland-protocols,
   libxkbcommon,
   wayland-scanner,
+  libdecor,
 
   withExamples ? (stdenv.buildPlatform == stdenv.hostPlatform),
 
@@ -118,6 +119,7 @@ stdenv.mkDerivation (finalAttrs: {
     wayland
     wayland-protocols
     libxkbcommon
+    libdecor
   ]
   ++ lib.optionals withCairo [
     cairo
