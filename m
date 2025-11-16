From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia-container-toolkit: disable create-symlinks hook
Date: Sun, 16 Nov 2025 17:58:36 +0000
Message-ID: <461949.rc2532126336@nixpkgs.nixlore.dev>
In-Reply-To: <461949.rc2531975173@nixpkgs.nixlore.dev>
References: <461949@nixpkgs.nixlore.dev> <461949.rc2531975173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461949#discussion_r2532126336
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/nvidia-container-toolkit/default.nix b/nixos/modules/services/hardware/nvidia-container-toolkit/default.nix
> @@ -232,12 +232,8 @@
> [...]
> -                hostPath = "${lib.getLib nvidia-driver}/etc";
> -                containerPath = "${lib.getLib nvidia-driver}/etc";
> -              }
> -              {
> -                hostPath = "${lib.getLib nvidia-driver}/share";
> -                containerPath = "${lib.getLib nvidia-driver}/share";
> +                hostPath = "${lib.getLib nvidia-driver}";
> +                containerPath = "${lib.getLib nvidia-driver}";

While I still have to figure out **exactly** why (some symlinking behavior might be the culprit), you can see the difference in this diff. I did run `podman run --rm --device=nvidia.com/gpu=all -it ubuntu:latest sh -c 'apt update; apt install -y tree; tree /nix'` twice; one with the granular (past) behavior, and the second one with the full mount (we just merged.):

```diff
--- granular.txt        2025-11-16 18:55:15.080413007 +0100
+++ not-granular.txt    2025-11-16 18:52:43.215891883 +0100
@@ -647,61 +647,95 @@
     |   |       `-- vendors
     |   |           `-- nvidia.icd
     |   |-- lib
+    |   |   |-- gbm
+    |   |   |   `-- nvidia-drm_gbm.so -> ../libnvidia-allocator.so.1
+    |   |   |-- libEGL_nvidia.so -> libEGL_nvidia.so.0
     |   |   |-- libEGL_nvidia.so.0 -> libEGL_nvidia.so.580.105.08
     |   |   |-- libEGL_nvidia.so.580.105.08
+    |   |   |-- libGLESv1_CM_nvidia.so -> libGLESv1_CM_nvidia.so.1
     |   |   |-- libGLESv1_CM_nvidia.so.1 -> libGLESv1_CM_nvidia.so.580.105.08
     |   |   |-- libGLESv1_CM_nvidia.so.580.105.08
+    |   |   |-- libGLESv2_nvidia.so -> libGLESv2_nvidia.so.2
     |   |   |-- libGLESv2_nvidia.so.2 -> libGLESv2_nvidia.so.580.105.08
     |   |   |-- libGLESv2_nvidia.so.580.105.08
+    |   |   |-- libGLX_indirect.so.0 -> libGLX_nvidia.so.580.105.08
+    |   |   |-- libGLX_nvidia.so -> libGLX_nvidia.so.0
     |   |   |-- libGLX_nvidia.so.0 -> libGLX_nvidia.so.580.105.08
     |   |   |-- libGLX_nvidia.so.580.105.08
+    |   |   |-- libcuda.so -> libcuda.so.1
     |   |   |-- libcuda.so.1 -> libcuda.so.580.105.08
     |   |   |-- libcuda.so.580.105.08
+    |   |   |-- libcudadebugger.so -> libcudadebugger.so.1
     |   |   |-- libcudadebugger.so.1 -> libcudadebugger.so.580.105.08
     |   |   |-- libcudadebugger.so.580.105.08
+    |   |   |-- libglxserver_nvidia.so -> libglxserver_nvidia.so.580.105.08
     |   |   |-- libglxserver_nvidia.so.580.105.08
+    |   |   |-- libnvcuvid.so -> libnvcuvid.so.1
     |   |   |-- libnvcuvid.so.1 -> libnvcuvid.so.580.105.08
     |   |   |-- libnvcuvid.so.580.105.08
+    |   |   |-- libnvidia-allocator.so -> libnvidia-allocator.so.1
     |   |   |-- libnvidia-allocator.so.1 -> libnvidia-allocator.so.580.105.08
     |   |   |-- libnvidia-allocator.so.580.105.08
+    |   |   |-- libnvidia-cfg.so -> libnvidia-cfg.so.1
     |   |   |-- libnvidia-cfg.so.1 -> libnvidia-cfg.so.580.105.08
     |   |   |-- libnvidia-cfg.so.580.105.08
     |   |   |-- libnvidia-egl-gbm.so.1 -> libnvidia-egl-gbm.so.1.1.2
     |   |   |-- libnvidia-egl-gbm.so.1.1.2
     |   |   |-- libnvidia-egl-wayland.so.1 -> libnvidia-egl-wayland.so.1.1.20
     |   |   |-- libnvidia-egl-wayland.so.1.1.20
+    |   |   |-- libnvidia-eglcore.so -> libnvidia-eglcore.so.580.105.08
     |   |   |-- libnvidia-eglcore.so.580.105.08
+    |   |   |-- libnvidia-encode.so -> libnvidia-encode.so.1
     |   |   |-- libnvidia-encode.so.1 -> libnvidia-encode.so.580.105.08
     |   |   |-- libnvidia-encode.so.580.105.08
+    |   |   |-- libnvidia-fbc.so -> libnvidia-fbc.so.1
     |   |   |-- libnvidia-fbc.so.1 -> libnvidia-fbc.so.580.105.08
     |   |   |-- libnvidia-fbc.so.580.105.08
+    |   |   |-- libnvidia-glcore.so -> libnvidia-glcore.so.580.105.08
     |   |   |-- libnvidia-glcore.so.580.105.08
+    |   |   |-- libnvidia-glsi.so -> libnvidia-glsi.so.580.105.08
     |   |   |-- libnvidia-glsi.so.580.105.08
+    |   |   |-- libnvidia-glvkspirv.so -> libnvidia-glvkspirv.so.580.105.08
     |   |   |-- libnvidia-glvkspirv.so.580.105.08
+    |   |   |-- libnvidia-gpucomp.so -> libnvidia-gpucomp.so.580.105.08
     |   |   |-- libnvidia-gpucomp.so.580.105.08
+    |   |   |-- libnvidia-ml.so -> libnvidia-ml.so.1
     |   |   |-- libnvidia-ml.so.1 -> libnvidia-ml.so.580.105.08
     |   |   |-- libnvidia-ml.so.580.105.08
+    |   |   |-- libnvidia-ngx.so -> libnvidia-ngx.so.1
     |   |   |-- libnvidia-ngx.so.1 -> libnvidia-ngx.so.580.105.08
     |   |   |-- libnvidia-ngx.so.580.105.08
+    |   |   |-- libnvidia-nvvm.so -> libnvidia-nvvm.so.4
     |   |   |-- libnvidia-nvvm.so.4 -> libnvidia-nvvm.so.580.105.08
     |   |   |-- libnvidia-nvvm.so.580.105.08
+    |   |   |-- libnvidia-opencl.so -> libnvidia-opencl.so.1
     |   |   |-- libnvidia-opencl.so.1 -> libnvidia-opencl.so.580.105.08
     |   |   |-- libnvidia-opencl.so.580.105.08
+    |   |   |-- libnvidia-opticalflow.so -> libnvidia-opticalflow.so.1
     |   |   |-- libnvidia-opticalflow.so.1 -> libnvidia-opticalflow.so.580.105.08
     |   |   |-- libnvidia-opticalflow.so.580.105.08
+    |   |   |-- libnvidia-pkcs11-openssl3.so -> libnvidia-pkcs11-openssl3.so.580.105.08
     |   |   |-- libnvidia-pkcs11-openssl3.so.580.105.08
+    |   |   |-- libnvidia-present.so -> libnvidia-present.so.580.105.08
     |   |   |-- libnvidia-present.so.580.105.08
+    |   |   |-- libnvidia-ptxjitcompiler.so -> libnvidia-ptxjitcompiler.so.1
     |   |   |-- libnvidia-ptxjitcompiler.so.1 -> libnvidia-ptxjitcompiler.so.580.105.08
     |   |   |-- libnvidia-ptxjitcompiler.so.580.105.08
+    |   |   |-- libnvidia-rtcore.so -> libnvidia-rtcore.so.580.105.08
     |   |   |-- libnvidia-rtcore.so.580.105.08
+    |   |   |-- libnvidia-sandboxutils.so -> libnvidia-sandboxutils.so.1
     |   |   |-- libnvidia-sandboxutils.so.1 -> libnvidia-sandboxutils.so.580.105.08
     |   |   |-- libnvidia-sandboxutils.so.580.105.08
+    |   |   |-- libnvidia-tls.so -> libnvidia-tls.so.580.105.08
     |   |   |-- libnvidia-tls.so.580.105.08
+    |   |   |-- libnvidia-vksc-core.so -> libnvidia-vksc-core.so.1
     |   |   |-- libnvidia-vksc-core.so.1 -> libnvidia-vksc-core.so.580.105.08
     |   |   |-- libnvidia-vksc-core.so.580.105.08
+    |   |   |-- libnvoptix.so -> libnvoptix.so.1
     |   |   |-- libnvoptix.so.1 -> libnvoptix.so.580.105.08
     |   |   |-- libnvoptix.so.580.105.08
     |   |   `-- vdpau
+    |   |       |-- libvdpau_nvidia.so -> libvdpau_nvidia.so.1
     |   |       |-- libvdpau_nvidia.so.1 -> libvdpau_nvidia.so.580.105.08
     |   |       `-- libvdpau_nvidia.so.580.105.08
     |   `-- share
@@ -727,4 +761,4 @@
                         |-- gsp_ga10x.bin
                         `-- gsp_tu10x.bin

-36 directories, 692 files
+37 directories, 725 files
```

You can see for example, `libcuda.so` present among others with the new approach...
