From: "Abdullah Imad" <me@imad.nyc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 099/100] plasticity: 25.3.9 -> 26.1.3
Date: Tue, 09 Jun 2026 00:31:03 +0000
Message-ID: <529715.patch.adc6ec516ecf@nixpkgs.nixlore.dev>
In-Reply-To: <529715@nixpkgs.nixlore.dev>
References: <529715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529715/commits/adc6ec516ecf85733b5b50372f8240e80275750a
X-GitHub-Login: W1Z44RD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream changed how it ships GPU bits; the prior --use-gl=egl wrapper
flag is no longer enough. Replace it with a patchelf-time fix:

  - --add-needed libGL.so.1 with a libGL rpath on the Plasticity binary
  - replace the bundled libvulkan.so.1 with a symlink to the nixpkgs
    vulkan-loader

This resolves the GPU init failures reported on 25.3.9
("Passthrough is not supported, GL is egl, ANGLE is" and
glXQueryExtensionsString returning NULL with Mesa 26).

Fixes: https://github.com/NixOS/nixpkgs/issues/487729
---
 pkgs/by-name/pl/plasticity/package.nix | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pl/plasticity/package.nix b/pkgs/by-name/pl/plasticity/package.nix
index 7a29cb1f65ab..ca3725ffc902 100644
--- a/pkgs/by-name/pl/plasticity/package.nix
+++ b/pkgs/by-name/pl/plasticity/package.nix
@@ -18,6 +18,7 @@
   libnotify,
   libxkbcommon,
   libgbm,
+  libGL,
   nspr,
   nss,
   openssl,
@@ -122,9 +123,17 @@ stdenv.mkDerivation rec {
     runHook postInstall
   '';
 
-  #--use-gl=egl for it to use hardware rendering it seems. Otherwise there are terrible framerates
   preFixup = ''
-    gappsWrapperArgs+=(--add-flags "--use-gl=egl")
+    patchelf --add-needed libGL.so.1 \
+      --set-rpath "${
+        lib.makeLibraryPath [
+          libGL
+        ]
+      }" \
+      $out/bin/Plasticity
+
+    rm "$out/lib/Plasticity/libvulkan.so.1"
+    ln -s -t "$out/lib/Plasticity" "${lib.getLib vulkan-loader}/lib/libvulkan.so.1"
   '';
 
   meta = {
