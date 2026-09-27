From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ffmpeg_{4,6,7,8}: use `install_name_tool` to set rpath on Darwin
Date: Sun, 27 Sep 2026 10:59:18 +0000
Message-ID: <567430.patch.e5d6d7b470bd@nixpkgs.nixlore.dev>
In-Reply-To: <567430@nixpkgs.nixlore.dev>
References: <567430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567430/commits/e5d6d7b470bda67901f478c949bf24b12100ea8f
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/ffmpeg/generic.nix | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
index 20b20be026d9..d03663068905 100644
--- a/pkgs/development/libraries/ffmpeg/generic.nix
+++ b/pkgs/development/libraries/ffmpeg/generic.nix
@@ -1057,15 +1057,20 @@ stdenv.mkDerivation (
     # Set RUNPATH so that libnvcuvid and libcuda in /run/opengl-driver(-32)/lib can be found.
     # See the explanation in addDriverRunpath.
     postFixup =
+      let
+        vulkanLoaderPath = lib.makeLibraryPath [ vulkan-loader ];
+        addLibvulkanRpath = versionAtLeast version "5.0" && withVulkan;
+      in
       optionalString (stdenv.hostPlatform.isLinux && withLib) ''
         addDriverRunpath ${placeholder "lib"}/lib/libavcodec.so
         addDriverRunpath ${placeholder "lib"}/lib/libavutil.so
       ''
       # https://trac.ffmpeg.org/ticket/10809
-      + optionalString (versionAtLeast version "5.0" && withVulkan && !stdenv.hostPlatform.isMinGW) ''
-        patchelf $lib/lib/libavcodec.so --add-needed libvulkan.so --add-rpath ${
-          lib.makeLibraryPath [ vulkan-loader ]
-        }
+      + optionalString (addLibvulkanRpath && stdenv.hostPlatform.isDarwin) ''
+        install_name_tool $lib/lib/libavcodec.dylib -add_rpath ${vulkanLoaderPath}
+      ''
+      + optionalString (addLibvulkanRpath && stdenv.hostPlatform.isElf) ''
+        patchelf $lib/lib/libavcodec.so --add-needed libvulkan.so --add-rpath ${vulkanLoaderPath}
       '';
 
     enableParallelBuilding = true;
