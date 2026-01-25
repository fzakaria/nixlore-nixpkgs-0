From: "rszyma" <rszyma.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] airshipper: fix patches
Date: Sun, 25 Jan 2026 17:31:28 +0000
Message-ID: <483701.patch.db3cdac7c7bc@nixpkgs.nixlore.dev>
In-Reply-To: <483701@nixpkgs.nixlore.dev>
References: <483701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483701/commits/db3cdac7c7bcfb0cd6d8afc199674eef31cc34ed
X-GitHub-Login: rszyma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ai/airshipper/package.nix | 34 ++++++++++++++++----------
 1 file changed, 21 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/ai/airshipper/package.nix b/pkgs/by-name/ai/airshipper/package.nix
index 73f838a1f1e4..9f03cb46ff0c 100644
--- a/pkgs/by-name/ai/airshipper/package.nix
+++ b/pkgs/by-name/ai/airshipper/package.nix
@@ -27,8 +27,8 @@
 }:
 let
   version = "0.17.0";
-  # Patch for airshipper to install veloren
-  patch =
+
+  patchVoxygen =
     let
       runtimeLibs = [
         udev
@@ -42,20 +42,28 @@ let
         libXi
         vulkan-loader
         libGL
+        wayland
+        wayland-protocols
       ];
     in
-    writeShellScript "patch" ''
-      echo "making binaries executable"
-      chmod +x {veloren-voxygen,veloren-server-cli}
-      echo "patching dynamic linkers"
-      ${patchelf}/bin/patchelf \
-        --set-interpreter "${stdenv.cc.bintools.dynamicLinker}" \
-        veloren-server-cli
+    writeShellScript "patch-veloren-voxygen" ''
+      echo "making veloren-voxygen executable"
+      chmod +x veloren-voxygen
+      echo "patching veloren-voxygen dynamic linker"
       ${patchelf}/bin/patchelf \
         --set-interpreter "${stdenv.cc.bintools.dynamicLinker}" \
         --set-rpath "${lib.makeLibraryPath runtimeLibs}" \
         veloren-voxygen
     '';
+
+  patchServerCLI = writeShellScript "patch-veloren-server-cli" ''
+    echo "making veloren-server-cli executable"
+    chmod +x veloren-server-cli
+    echo "patching veloren-server-cli dynamic linker"
+    ${patchelf}/bin/patchelf \
+      --set-interpreter "${stdenv.cc.bintools.dynamicLinker}" \
+      veloren-server-cli
+  '';
 in
 rustPlatform.buildRustPackage {
   pname = "airshipper";
@@ -109,14 +117,14 @@ rustPlatform.buildRustPackage {
         libXrandr
         libXi
         libXcursor
+        openssl
       ];
     in
     ''
-      # We set LD_LIBRARY_PATH instead of using patchelf in order to propagate the libs
-      # to both Airshipper itself as well as the binaries downloaded by Airshipper.
+      patchelf --set-rpath "${libPath}" "$out/bin/airshipper"
       wrapProgram "$out/bin/airshipper" \
-        --set VELOREN_PATCHER "${patch}" \
-        --prefix LD_LIBRARY_PATH : "${libPath}"
+        --set VELOREN_VOXYGEN_PATCHER "${patchVoxygen}" \
+        --set VELOREN_SERVER_CLI_PATCHER "${patchServerCLI}"
     '';
 
   doCheck = false;
