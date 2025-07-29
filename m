From: "Adminy" <22717869+adminy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libpisp: fix backend.json path not found
Date: Tue, 29 Jul 2025 07:36:13 +0000
Message-ID: <429288.patch.22f99ed20346@nixpkgs.nixlore.dev>
In-Reply-To: <429288@nixpkgs.nixlore.dev>
References: <429288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429288/commits/22f99ed203469a409e4c7fcb728cb5b6d5ddcbee
X-GitHub-Login: adminy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Libpisp does a RUNPATH or RPATH lookup to check where the binary is installed and points to the incorrect location for the backend Json file. One way to solve this is to make the program  think it's not installed in which case, it will go to the correct backend.json file. For this we need to stop relying on RUNPATH, so we remove it.
---
 pkgs/by-name/li/libpisp/package.nix | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/pkgs/by-name/li/libpisp/package.nix b/pkgs/by-name/li/libpisp/package.nix
index d7aa73b00722..013ca8ed5b5c 100644
--- a/pkgs/by-name/li/libpisp/package.nix
+++ b/pkgs/by-name/li/libpisp/package.nix
@@ -7,6 +7,8 @@
   ninja,
   boost,
   nlohmann_json,
+  glibc,
+  libgcc,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -30,6 +32,20 @@ stdenv.mkDerivation (finalAttrs: {
     nlohmann_json
   ];
 
+  preFixup = ''
+    so=$out/lib/libpisp.so.1
+    patchelf --set-soname $so $so
+    patchelf --remove-rpath $so
+    needed=$(patchelf --print-needed $so)
+    for pkg in ${glibc} ${boost} ${libgcc} ${stdenv.cc.cc.lib}; do
+      for lib in $needed; do
+        for libpath in $(find -L $pkg/lib -type f -name "$lib"); do
+          patchelf --replace-needed $lib $libpath $so
+        done
+      done
+    done
+  '';
+
   meta = with lib; {
     homepage = "https://github.com/raspberrypi/libpisp";
     description = "Helper library to generate run-time configuration for the Raspberry Pi ISP (PiSP), consisting of the Frontend and Backend hardware components";
