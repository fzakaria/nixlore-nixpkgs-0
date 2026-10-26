From: "Youser Nayme" <7685106-NeuralModder@users.noreply.gitlab.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] airshipper: fix binary patchers
Date: Mon, 26 Oct 2026 17:41:52 +0000
Message-ID: <579312.patch.b8e34532bb21@nixpkgs.nixlore.dev>
In-Reply-To: <579312@nixpkgs.nixlore.dev>
References: <579312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579312/commits/b8e34532bb2132202bb41e8f5c20c643fb715703
X-GitHub-Login: NeuralModder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The patcher was split in two for the 0.17.0 release. The package was
updated without human intervention, so it has been broken for the last 8
months.

(cherry picked from commit a826a5fe5cda291d7fff06512bb7702d2ec66bd2)
---
 pkgs/by-name/ai/airshipper/package.nix | 27 ++++++++++++++++----------
 1 file changed, 17 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/ai/airshipper/package.nix b/pkgs/by-name/ai/airshipper/package.nix
index 3e21da8fefb4..ca457f4b2809 100644
--- a/pkgs/by-name/ai/airshipper/package.nix
+++ b/pkgs/by-name/ai/airshipper/package.nix
@@ -27,8 +27,8 @@
 }:
 let
   version = "0.17.0";
-  # Patch for airshipper to install veloren
-  patch =
+  # Patch for airshipper to install veloren client
+  patchVoxygen =
     let
       runtimeLibs = [
         udev
@@ -44,18 +44,24 @@ let
         libGL
       ];
     in
-    writeShellScript "patch" ''
-      echo "making binaries executable"
-      chmod +x {veloren-voxygen,veloren-server-cli}
-      echo "patching dynamic linkers"
-      ${patchelf}/bin/patchelf \
-        --set-interpreter "${stdenv.cc.bintools.dynamicLinker}" \
-        veloren-server-cli
+    writeShellScript "voxygen-patch" ''
+      echo "making veloren-voxygen executable"
+      chmod +x veloren-voxygen
+      echo "patching veloren-voxygen dynamic linker"
       ${patchelf}/bin/patchelf \
         --set-interpreter "${stdenv.cc.bintools.dynamicLinker}" \
         --set-rpath "${lib.makeLibraryPath runtimeLibs}" \
         veloren-voxygen
     '';
+  # Patch for airshipper to install veloren server
+  patchServer = writeShellScript "server-cli-patch" ''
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
@@ -115,7 +121,8 @@ rustPlatform.buildRustPackage {
       # We set LD_LIBRARY_PATH instead of using patchelf in order to propagate the libs
       # to both Airshipper itself as well as the binaries downloaded by Airshipper.
       wrapProgram "$out/bin/airshipper" \
-        --set VELOREN_PATCHER "${patch}" \
+        --set VELOREN_VOXYGEN_PATCHER "${patchVoxygen}" \
+        --set VELOREN_SERVER_CLI_PATCHER "${patchServer}" \
         --prefix LD_LIBRARY_PATH : "${libPath}"
     '';
 
