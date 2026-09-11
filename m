From: "Aiden Schembri" <aidsch0605@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] angle: use nixpkgs vulkan loader
Date: Fri, 11 Sep 2026 17:35:41 +0000
Message-ID: <562350.patch.513544617d8a@nixpkgs.nixlore.dev>
In-Reply-To: <562350@nixpkgs.nixlore.dev>
References: <562350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562350/commits/513544617d8a640707e7e61d3ad49dd591f2ad06
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/angle/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/an/angle/package.nix b/pkgs/by-name/an/angle/package.nix
index 4038c508da07..1d2ef582bd33 100644
--- a/pkgs/by-name/an/angle/package.nix
+++ b/pkgs/by-name/an/angle/package.nix
@@ -16,6 +16,7 @@
   wayland,
   pciutils,
   libGL,
+  vulkan-loader,
   apple-sdk_15,
   fixDarwinDylibNames,
   xcbuild,
@@ -182,6 +183,12 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
+  postInstall = lib.optionalString stdenv.hostPlatform.isLinux ''
+    # Use nixpkgs' Vulkan loader so NixOS graphics drivers are found.
+    ln -sfn ${lib.getLib vulkan-loader}/lib/libvulkan.so.1 \
+      "$out/lib/libvulkan.so.1"
+  '';
+
   postFixup = lib.optionalString stdenv.hostPlatform.isDarwin ''
     install_name_tool \
         -change ./libGLESv2.dylib \
