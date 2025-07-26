From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mesa.llvmpipeHook: fix GLX, add GBM, add comments
Date: Sat, 26 Jul 2025 11:05:05 +0000
Message-ID: <428569.patch.edbfa174ea7f@nixpkgs.nixlore.dev>
In-Reply-To: <428569@nixpkgs.nixlore.dev>
References: <428569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428569/commits/edbfa174ea7f9b13458cffe2f0d1f6ebd1808202
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/mesa/llvmpipe-hook.sh | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/development/libraries/mesa/llvmpipe-hook.sh b/pkgs/development/libraries/mesa/llvmpipe-hook.sh
index 35979eaa5cb6..b5d2c034eb09 100644
--- a/pkgs/development/libraries/mesa/llvmpipe-hook.sh
+++ b/pkgs/development/libraries/mesa/llvmpipe-hook.sh
@@ -1,12 +1,26 @@
 # shellcheck shell=bash
 
+# Mesa: force software rendering
 # https://docs.mesa3d.org/envvars.html
 export LIBGL_ALWAYS_SOFTWARE=true
 export LIBGL_DRIVERS_PATH=@mesa@/lib/dri
 
+# GLX
+# glvnd just does dlopen("libGLX_%s.so"), so we have to resort to
+# LD_LIBRARY_PATH, which is bad but what can you do.
+# FIXME: maybe change glvnd to allow specifying this properly
+export LD_LIBRARY_PATH=@mesa@/lib:${LD_LIBRARY_PATH:-}
+export __GLX_VENDOR_LIBRARY_NAME=mesa
+
+# EGL
 # https://github.com/NVIDIA/libglvnd/blob/master/src/EGL/icd_enumeration.md
 export __EGL_VENDOR_LIBRARY_FILENAMES=@mesa@/share/glvnd/egl_vendor.d/50_mesa.json
 
+# GBM
+export GBM_BACKENDS_PATH=@mesa@/lib/gbm
+export GBM_BACKEND=dri
+
+# Vulkan
 # https://github.com/KhronosGroup/Vulkan-Loader/blob/main/docs/LoaderInterfaceArchitecture.md
 # glob because the filenames contain an architecture suffix
 # echo is needed to force-expand the glob
