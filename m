From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] imv: fix libGL dependency
Date: Thu, 27 Nov 2025 20:29:14 +0000
Message-ID: <465731.patch.a0f58333b6f7@nixpkgs.nixlore.dev>
In-Reply-To: <465731@nixpkgs.nixlore.dev>
References: <465731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465731/commits/a0f58333b6f778dc92df08ff536d2b70bb3c49ff
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 pkgs/by-name/im/imv/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/im/imv/package.nix b/pkgs/by-name/im/imv/package.nix
index d1df7127c998..1bc876928f24 100644
--- a/pkgs/by-name/im/imv/package.nix
+++ b/pkgs/by-name/im/imv/package.nix
@@ -16,7 +16,7 @@
   withWindowSystem ? if stdenv.hostPlatform.isLinux then "all" else "x11",
   xorg,
   libxkbcommon,
-  libGLU,
+  libGL,
   wayland,
   wayland-protocols,
   wayland-scanner,
@@ -49,7 +49,6 @@ let
   windowSystems = {
     all = windowSystems.x11 ++ windowSystems.wayland;
     x11 = [
-      libGLU
       xorg.libxcb
       xorg.libX11
     ];
@@ -123,6 +122,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     cmocka
+    libGL
     icu
     libxkbcommon
     pango
