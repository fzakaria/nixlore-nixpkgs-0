From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] airshipper: make patchVoxygen, patchServer and runtimeLibs overrideable
Date: Thu, 13 Aug 2026 13:24:34 +0000
Message-ID: <552298.patch.52d833638a06@nixpkgs.nixlore.dev>
In-Reply-To: <552298@nixpkgs.nixlore.dev>
References: <552298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552298/commits/52d833638a062ffc3c58a8cba4cb20d46bbf7537
X-GitHub-Login: NeuralModder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ai/airshipper/package.nix | 41 ++++++++++++++------------
 1 file changed, 22 insertions(+), 19 deletions(-)

diff --git a/pkgs/by-name/ai/airshipper/package.nix b/pkgs/by-name/ai/airshipper/package.nix
index 7068cc56482f..f698fa4c45fe 100644
--- a/pkgs/by-name/ai/airshipper/package.nix
+++ b/pkgs/by-name/ai/airshipper/package.nix
@@ -25,23 +25,7 @@
 let
   # Patch for airshipper to install veloren client
   patchVoxygen =
-    let
-      runtimeLibs = [
-        udev
-        alsa-lib
-        (lib.getLib stdenv.cc.cc)
-        libxkbcommon
-        libxcb
-        libx11
-        libxcursor
-        libxrandr
-        libxi
-        vulkan-loader
-        libGL
-        wayland
-        wayland-protocols
-      ];
-    in
+    runtimeLibs:
     writeShellScript "voxygen-patch" ''
       echo "making veloren-voxygen executable"
       chmod +x veloren-voxygen
@@ -98,6 +82,25 @@ rustPlatform.buildRustPackage (finalAttrs: {
     install -Dm444    "client/assets/net.veloren.airshipper.png"  "$out/share/icons/net.veloren.airshipper.png"
   '';
 
+  passthru = {
+    inherit patchVoxygen patchServer;
+    runtimeLibs = [
+      udev
+      alsa-lib
+      (lib.getLib stdenv.cc.cc)
+      libxkbcommon
+      libxcb
+      libx11
+      libxcursor
+      libxrandr
+      libxi
+      vulkan-loader
+      libGL
+      wayland
+      wayland-protocols
+    ];
+  };
+
   postFixup = ''
     ${patchelf}/bin/patchelf \
       --set-rpath ${
@@ -110,8 +113,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
         )
       } "$out/bin/airshipper"
     wrapProgram "$out/bin/airshipper" \
-      --set VELOREN_VOXYGEN_PATCHER "${patchVoxygen}" \
-      --set VELOREN_SERVER_CLI_PATCHER "${patchServer}"
+      --set VELOREN_VOXYGEN_PATCHER "${finalAttrs.passthru.patchVoxygen finalAttrs.passthru.runtimeLibs}" \
+      --set VELOREN_SERVER_CLI_PATCHER "${finalAttrs.passthru.patchServer}"
   '';
 
   doCheck = false;
