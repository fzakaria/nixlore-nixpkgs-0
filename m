From: "Sergey Makarov" <12733495+SeTSeR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] fvwm3: 1.1.0 -> 1.1.5
Date: Sat, 21 Nov 2026 21:08:01 +0000
Message-ID: <591476.patch.5462f1e65694@nixpkgs.nixlore.dev>
In-Reply-To: <591476@nixpkgs.nixlore.dev>
References: <591476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591476/commits/5462f1e6569476cd18b0ff97d0fa9377c2334e84
X-GitHub-Login: SeTSeR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sergey Makarov <12733495+SeTSeR@users.noreply.github.com>
---
 pkgs/by-name/fv/fvwm3/package.nix | 38 ++++++++++++++++++++++---------
 1 file changed, 27 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/fv/fvwm3/package.nix b/pkgs/by-name/fv/fvwm3/package.nix
index 7e9af66bab1e..0a4bae0cfe83 100644
--- a/pkgs/by-name/fv/fvwm3/package.nix
+++ b/pkgs/by-name/fv/fvwm3/package.nix
@@ -1,53 +1,64 @@
 {
   lib,
   asciidoctor,
-  autoconf269,
-  autoreconfHook,
   cairo,
   fetchFromGitHub,
   fontconfig,
   freetype,
   fribidi,
+  gettext,
+  go,
   libsm,
   libx11,
   libxcursor,
+  libxext,
   libxft,
   libxi,
   libxinerama,
+  libxkbcommon,
   libxpm,
   libxrandr,
+  libxrender,
   libxt,
   libevent,
   libintl,
   libpng,
   librsvg,
   libxslt,
+  meson,
+  ninja,
   perl,
   pkg-config,
   python3Packages,
   readline,
   sharutils,
   stdenv,
+  writableTmpDirAsHomeHook,
+  xtrans,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "fvwm3";
-  version = "1.1.0";
+  version = "1.1.5";
 
   src = fetchFromGitHub {
     owner = "fvwmorg";
     repo = "fvwm3";
     rev = finalAttrs.version;
-    hash = "sha256-y1buTWO1vHzloh2e4EK1dkD0uQa7lIFUbNMkEe5x6Vo=";
+    hash = "sha256-ODvQiIunMqzPe4fbA6bCtp2+E7L8Eo4m1peX99ZcglQ=";
   };
 
-  # Build fails with autoconf 2.73
   nativeBuildInputs = [
-    autoconf269
-    autoreconfHook
     asciidoctor
+    gettext
+    go
+    meson
+    ninja
     pkg-config
     python3Packages.wrapPython
+    python3Packages.python
+    perl
+    writableTmpDirAsHomeHook
   ];
 
   buildInputs = [
@@ -58,29 +69,34 @@ stdenv.mkDerivation (finalAttrs: {
     libsm
     libx11
     libxcursor
+    libxext
     libxft
     libxi
     libxinerama
+    libxkbcommon
     libxpm
     libxrandr
+    libxrender
     libxt
     libevent
     libintl
     libpng
     librsvg
     libxslt
-    perl
-    python3Packages.python
     readline
     sharutils
+    xtrans
   ];
 
   pythonPath = [
     python3Packages.pyxdg
   ];
 
-  configureFlags = [
-    (lib.enableFeature true "mandoc")
+  # There is script named `build` in project root, so rename build dir to avoid conflict.
+  mesonBuildDir = "meson-build-dir";
+
+  mesonFlags = [
+    (lib.mesonBool "mandoc" true)
   ];
 
   postFixup = ''
