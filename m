From: "Can H. Tartanoglu" <gpg@rotas.mozmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zoom-us: wire libva, libice, and NixOS OpenCL ICDs on Linux
Date: Sat, 05 Dec 2026 08:57:56 +0000
Message-ID: <597853.patch.7b6a6dbccfca@nixpkgs.nixlore.dev>
In-Reply-To: <597853@nixpkgs.nixlore.dev>
References: <597853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597853/commits/7b6a6dbccfca5b01c7de12f498183d9fc2731157
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add missing Linux GPU/graphics runtime dependencies to zoom-us's buildFHSEnv:

- Add pkgs.libva so Zoom's bundled CEF (ZoomWebviewHost / cef/libcef.so) can
  dlopen libva.so.2 and libva-drm.so.2 for VA-API video decode/encode,
  matching chromium, firefox, discord, and steam.
- Add pkgs.libice to satisfy libdvf.so's direct DT_NEEDED libICE.so.6
  (alongside existing pkgs.libsm); otherwise dlopen(/opt/zoom/libdvf.so)
  fails in a clean process.
- Export OCL_ICD_VENDORS=/run/opengl-driver/etc/OpenCL/vendors in the FHS
  profile as a fallback when neither OCL_ICD_VENDORS nor OPENCL_VENDOR_PATH
  is set and /etc/OpenCL/vendors is not supplied by targetPkgs, so Zoom's
  bundled libOpenCL.so.1 (used by libcml.so / libclDNN64.so) discovers
  NixOS OpenCL ICDs without masking or conflicting with targetPkgs.
---
 pkgs/by-name/zo/zoom-us/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/zo/zoom-us/package.nix b/pkgs/by-name/zo/zoom-us/package.nix
index 624872e803ca..ea71f6d38fd7 100644
--- a/pkgs/by-name/zo/zoom-us/package.nix
+++ b/pkgs/by-name/zo/zoom-us/package.nix
@@ -168,8 +168,10 @@ let
       pkgs.libatomic_ops
       pkgs.libdrm
       pkgs.libgbm
+      pkgs.libice
       pkgs.libkrb5
       pkgs.libsm
+      pkgs.libva
       pkgs.libxi
       pkgs.libxkbcommon
       pkgs.libxslt
@@ -233,6 +235,11 @@ else
     targetPkgs = pkgs: (linuxGetDependencies pkgs) ++ [ unpacked ];
     extraPreBwrapCmds = "unset QT_PLUGIN_PATH";
     extraBwrapArgs = [ "--ro-bind ${unpacked}/opt /opt" ];
+    profile = ''
+      if [ -z "''${OCL_ICD_VENDORS+x}" ] && [ -z "''${OPENCL_VENDOR_PATH+x}" ] && [ ! -d /etc/OpenCL/vendors ] && [ -d /run/opengl-driver/etc/OpenCL/vendors ]; then
+        export OCL_ICD_VENDORS=/run/opengl-driver/etc/OpenCL/vendors
+      fi
+    '';
     runScript = "/opt/zoom/ZoomLauncher";
 
     extraInstallCommands = ''
