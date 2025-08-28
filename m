From: "Nova Hahn" <mail@novahahn.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] brscan4: Patch RPATH and add missing dependency for brsaneconfig4
Date: Thu, 28 Aug 2025 12:35:52 +0000
Message-ID: <437901.patch.8ae8786cab31@nixpkgs.nixlore.dev>
In-Reply-To: <437901@nixpkgs.nixlore.dev>
References: <437901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437901/commits/8ae8786cab31087ea523e13bb74726ff1e5b7709
X-GitHub-Login: novahahn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`brsaneconfig4` -q should work now
---
 pkgs/by-name/br/brscan4/package.nix | 20 +++++++++++---------
 1 file changed, 11 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/br/brscan4/package.nix b/pkgs/by-name/br/brscan4/package.nix
index 13410f5de668..fbd7a5d92e85 100644
--- a/pkgs/by-name/br/brscan4/package.nix
+++ b/pkgs/by-name/br/brscan4/package.nix
@@ -3,17 +3,13 @@
   lib,
   fetchurl,
   callPackage,
+  autoPatchelfHook,
   patchelf,
   makeWrapper,
+  avahi,
   libusb-compat-0_1,
 }:
 let
-  myPatchElf = file: ''
-    patchelf --set-interpreter \
-      ${stdenv.cc.libc}/lib/ld-linux${lib.optionalString stdenv.hostPlatform.is64bit "-x86-64"}.so.2 \
-      ${file}
-  '';
-
   udevRules = callPackage ./udev_rules_type1.nix { };
 
 in
@@ -39,16 +35,22 @@ stdenv.mkDerivation rec {
   '';
 
   nativeBuildInputs = [
+    autoPatchelfHook
     makeWrapper
     patchelf
     udevRules
   ];
-  buildInputs = [ libusb-compat-0_1 ];
+  buildInputs = [
+    avahi
+    libusb-compat-0_1
+  ];
   dontBuild = true;
 
-  postPatch = ''
-    ${myPatchElf "opt/brother/scanner/brscan4/brsaneconfig4"}
+  # Avoid dependency on X11 and legacy GTK. It doesn't look like brscan_gnetconfig, which
+  # links against GTK, is ever even called.
+  autoPatchelfIgnoreMissingDeps = [ "libgtk-x11-2.0.so.0" ];
 
+  postPatch = ''
     RPATH=${libusb-compat-0_1.out}/lib
     for a in usr/lib64/sane/*.so*; do
       if ! test -L $a; then
