From: "Luke Granger-Brown" <git@lukegb.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] libajantv2: (optionally) build Qt demos
Date: Sat, 10 Oct 2026 00:48:02 +0000
Message-ID: <572297.patch.2a381b55e405@nixpkgs.nixlore.dev>
In-Reply-To: <572297@nixpkgs.nixlore.dev>
References: <572297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572297/commits/2a381b55e40571a9ff88559260ea9b66301ba8dd
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These aren't enabled by default since we enable up with a circular
dependency, but you can have them if you want them.
---
 pkgs/by-name/li/libajantv2/package.nix | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/pkgs/by-name/li/libajantv2/package.nix b/pkgs/by-name/li/libajantv2/package.nix
index 7fc9a31d3814..eb7bfc656ddc 100644
--- a/pkgs/by-name/li/libajantv2/package.nix
+++ b/pkgs/by-name/li/libajantv2/package.nix
@@ -10,6 +10,8 @@
   alsa-lib,
   udev,
   linuxPackages,
+  enableQt ? false,
+  qt6,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -37,18 +39,32 @@ stdenv.mkDerivation (finalAttrs: {
     cmake
     ninja
     pkg-config
+  ]
+  ++ lib.optionals enableQt [
+    qt6.wrapQtAppsHook
   ];
   buildInputs = [
     mbedtls
     udev
     python3
     alsa-lib
+  ]
+  ++ lib.optionals enableQt [
+    qt6.qtbase
+    qt6.qtmultimedia
   ];
 
+  dontWrapQtApps = true;
+
   cmakeFlags = [
     (lib.cmakeBool "AJANTV2_BUILD_SHARED" true)
+    (lib.cmakeBool "AJA_DISABLE_QT" (!enableQt))
   ];
 
+  preFixup = lib.optionalString enableQt ''
+    wrapQtApp "$out/bin/ntv2qtmultiinput"
+    wrapQtApp "$out/bin/ntv2qtpreview"
+  '';
   postInstall = ''
     mkdir -p "$dev/lib/pkgconfig"
     cat >"$dev/lib/pkgconfig/libajantv2.pc" <<EOF
