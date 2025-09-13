From: "Bart Brouns" <bart@magnetophon.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xrandr-invert-colors: fix build,
Date: Sat, 13 Sep 2025 16:08:27 +0000
Message-ID: <442653.patch.c7c97059256d@nixpkgs.nixlore.dev>
In-Reply-To: <442653@nixpkgs.nixlore.dev>
References: <442653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442653/commits/c7c97059256d80e653f06bb6a21e245075ff93df
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

update to use current best practices
---
 .../xr/xrandr-invert-colors/package.nix       | 26 +++++++++++--------
 1 file changed, 15 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/xr/xrandr-invert-colors/package.nix b/pkgs/by-name/xr/xrandr-invert-colors/package.nix
index ecc75ba4c2b4..8cbf313d8540 100644
--- a/pkgs/by-name/xr/xrandr-invert-colors/package.nix
+++ b/pkgs/by-name/xr/xrandr-invert-colors/package.nix
@@ -3,33 +3,37 @@
   stdenv,
   fetchFromGitHub,
   libXrandr,
+  libxcb,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "xrandr-invert-colors";
   version = "0.02";
 
   src = fetchFromGitHub {
     owner = "zoltanp";
     repo = "xrandr-invert-colors";
-    rev = "v${version}";
-    sha256 = "sha256-MIbHNJFDQsvjPUbperTKKbHY5GSgItvRyV5OsfpzYT4=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-MIbHNJFDQsvjPUbperTKKbHY5GSgItvRyV5OsfpzYT4=";
   };
 
-  buildInputs = [ libXrandr ];
+  buildInputs = [
+    libXrandr
+    libxcb
+  ];
 
   installPhase = ''
-    mkdir -p $out/bin
-    mv xrandr-invert-colors.bin xrandr-invert-colors
-    install xrandr-invert-colors $out/bin
+    runHook preInstall
+    install -Dm755 xrandr-invert-colors.bin $out/bin/xrandr-invert-colors
+    runHook postInstall
   '';
 
-  meta = with lib; {
-    description = "Inverts the colors of your screen";
+  meta = {
+    description = "Invert colors on all screens, using XRandR";
     license = lib.licenses.gpl3Plus;
     homepage = "https://github.com/zoltanp/xrandr-invert-colors";
     maintainers = [ lib.maintainers.magnetophon ];
-    platforms = platforms.linux;
+    platforms = lib.platforms.linux;
     mainProgram = "xrandr-invert-colors";
   };
-}
+})
