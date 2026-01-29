From: "LRFLEW" <LRFLEW@aol.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] terraria-server: 1.4.5.0 -> 1.4.5.3
Date: Thu, 29 Jan 2026 14:09:37 +0000
Message-ID: <485058.patch.0800dace4d65@nixpkgs.nixlore.dev>
In-Reply-To: <485058@nixpkgs.nixlore.dev>
References: <485058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485058/commits/0800dace4d65e2b9db2084dfc33c2aba9ecc29b5
X-GitHub-Login: LRFLEW
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/terraria-server/package.nix | 43 ++++++++++++++++++++-
 1 file changed, 41 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/te/terraria-server/package.nix b/pkgs/by-name/te/terraria-server/package.nix
index a19b3c102f92..fa871eaee7a8 100644
--- a/pkgs/by-name/te/terraria-server/package.nix
+++ b/pkgs/by-name/te/terraria-server/package.nix
@@ -10,12 +10,12 @@
 
 stdenv.mkDerivation rec {
   pname = "terraria-server";
-  version = "1.4.5.0";
+  version = "1.4.5.3";
   urlVersion = lib.replaceStrings [ "." ] [ "" ] version;
 
   src = fetchurl {
     url = "https://terraria.org/api/download/pc-dedicated-server/terraria-server-${urlVersion}.zip";
-    hash = "sha256-PRA7cCFL2WJlT5Bat24PSgs9rhLu4C2mu5zWbut3kdQ=";
+    hash = "sha256-5W6XpGaWQTs9lSy1UJq60YR6mfvb3LTts9ppK05XNCg=";
   };
 
   nativeBuildInputs = [
@@ -38,6 +38,45 @@ stdenv.mkDerivation rec {
     runHook postInstall
   '';
 
+  # Starting with 1.4.5.1, the included build of SDL3 includes a .note.dlopen section,
+  # which lists all the possible runtime dependencies. Since this is a headless server,
+  # it doesn't actually need access to any of these libraries, but by default,
+  # autoPatchelfHook will result in a build error if it doesn't find them.
+  # This simply tells autoPatchelfHook to ignore these missing unused dependencies.
+  autoPatchelfIgnoreMissingDeps = [
+    "libusb-1.0.so.0"
+    "libGLESv1_CM.so.1"
+    "libGLES_CM.so.1"
+    "libGLESv2.so.2"
+    "libEGL.so.1"
+    "libGL.so.1"
+    "libasound.so.2"
+    "libjack.so.0"
+    "libpipewire-0.3.so.0"
+    "libpulse.so.0"
+    "libXtst.so.6"
+    "libXss.so.1"
+    "libXrandr.so.2"
+    "libXfixes.so.3"
+    "libXi.so.6"
+    "libXcursor.so.1"
+    "libXext.so.6"
+    "libX11.so.6"
+    "libX11-xcb.so.1"
+    "libvulkan.so.1"
+    "libdrm.so.2"
+    "libdecor-0.so.0"
+    "libxkbcommon.so.0"
+    "libwayland-cursor.so.0"
+    "libwayland-egl.so.1"
+    "libwayland-client.so.0"
+    "libfribidi.so.0"
+    "libthai.so.0"
+    "libdbus-1.so.3"
+    "libudev.so.1"
+    "libsteam_api.so"
+  ];
+
   meta = {
     homepage = "https://terraria.org";
     description = "Dedicated server for Terraria, a 2D action-adventure sandbox";
