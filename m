From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rtl_fm_streamer: unstable-2021-06-08 -> 0-unstable-2026-05-23
Date: Sun, 24 May 2026 10:39:38 +0000
Message-ID: <523588.patch.ba5c1b7adbea@nixpkgs.nixlore.dev>
In-Reply-To: <523588@nixpkgs.nixlore.dev>
References: <523588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523588/commits/ba5c1b7adbeafb8620927029ba3c3ab850f6f3c1
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/AlbrechtL/rtl_fm_streamer/compare/ceb2bf06883f986ed01aa57c84989ba35b6b9a27...7d98bcee154be86b772ab9440bc65361ac2cad67
---
 pkgs/by-name/rt/rtl_fm_streamer/package.nix | 24 +++++----------------
 1 file changed, 5 insertions(+), 19 deletions(-)

diff --git a/pkgs/by-name/rt/rtl_fm_streamer/package.nix b/pkgs/by-name/rt/rtl_fm_streamer/package.nix
index 777e927c92e5..0154b55258df 100644
--- a/pkgs/by-name/rt/rtl_fm_streamer/package.nix
+++ b/pkgs/by-name/rt/rtl_fm_streamer/package.nix
@@ -6,34 +6,20 @@
   pkg-config,
   libusb1,
   libev,
+  rtl-sdr,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rtl_fm_streamer";
-  version = "unstable-2021-06-08";
+  version = "0-unstable-2026-05-23";
 
   src = fetchFromGitHub {
     owner = "AlbrechtL";
     repo = "rtl_fm_streamer";
-    rev = "ceb2bf06883f986ed01aa57c84989ba35b6b9a27";
-    hash = "sha256-9M7GS6AC7HEJge04vl7V6ZdtwWvbMu/Rhaf9fwQa9WA=";
+    rev = "7d98bcee154be86b772ab9440bc65361ac2cad67";
+    hash = "sha256-IlZcxu9JMaiqY+Vu6Bv14JxpQeJqytugW4mAvS0qIKY=";
   };
 
-  postPatch = ''
-    substituteInPlace CMakeLists.txt \
-      --replace '/etc/udev/rules.d' "$out/etc/udev/rules.d"
-
-    substituteInPlace rtl-sdr.rules \
-      --replace 'MODE:="0666"' 'ENV{ID_SOFTWARE_RADIO}="1", MODE="0660", GROUP="plugdev"'
-
-    substituteInPlace CMakeLists.txt \
-      --replace-fail "cmake_minimum_required(VERSION 2.6)" "cmake_minimum_required(VERSION 3.10)"
-  '';
-
-  patches = [
-    ./use-stdbool.patch
-  ];
-
   nativeBuildInputs = [
     cmake
     pkg-config
@@ -42,6 +28,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     libusb1
     libev
+    rtl-sdr
   ];
 
   cmakeFlags = [
@@ -55,6 +42,5 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/AlbrechtL/rtl_fm_streamer";
     license = lib.licenses.gpl2Plus;
     maintainers = with lib.maintainers; [ doronbehar ];
-    broken = stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64;
   };
 })
