From: "manuelbb-upb" <mmanberk@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] virtualbox: add `libwayland-client.so.0` to RPATH
Date: Thu, 19 Feb 2026 08:49:00 +0000
Message-ID: <492016.patch.4cabba24f79d@nixpkgs.nixlore.dev>
In-Reply-To: <492016@nixpkgs.nixlore.dev>
References: <492016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492016/commits/4cabba24f79d78e13f088be792c1555e91b56bcd
X-GitHub-Login: manuelbb-upb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the current version (7.2.6), VirtualBox in Wayland requires
the shared library `libwayland-client.so.0`.
It is not automatically added to RPATH when given as a build input,
so we `patchelf` the final binaries.
---
 .../applications/virtualization/virtualbox/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/applications/virtualization/virtualbox/default.nix b/pkgs/applications/virtualization/virtualbox/default.nix
index a8be5d27f5a8..5046c6ae22ff 100644
--- a/pkgs/applications/virtualization/virtualbox/default.nix
+++ b/pkgs/applications/virtualization/virtualbox/default.nix
@@ -28,6 +28,7 @@
   libopus,
   libtpms,
   qt6,
+  wayland,
   pkg-config,
   which,
   docbook_xsl,
@@ -103,6 +104,13 @@ let
     qtscxml
     wrapQtAppsHook
     ;
+
+  patchelfWayland = binPath: ''
+    patchelf ${binPath} \
+      --add-needed libwayland-client.so.0 \
+      --add-rpath ${lib.makeLibraryPath [ wayland ]}
+  '';
+
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "virtualbox";
@@ -386,11 +394,13 @@ stdenv.mkDerivation (finalAttrs: {
 
   preFixup =
     optionalString (!headless) ''
+      ${patchelfWayland "$out/bin/VirtualBox"}
       wrapQtApp $out/bin/VirtualBox
     ''
     # If hardening is disabled, wrap the VirtualBoxVM binary instead of patching
     # the source code (see postPatch).
     + optionalString (!headless && !enableHardening) ''
+      ${patchelfWayland "$out/libexec/virtualbox/VirtualBoxVM"}
       wrapQtApp $out/libexec/virtualbox/VirtualBoxVM
     '';
 
