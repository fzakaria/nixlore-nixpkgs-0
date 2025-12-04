From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: docker: nvidia container runtime (--gpus all) broken on NixOS 25.11 and master
Date: Thu, 04 Dec 2025 17:05:08 +0000
Message-ID: <467809.c3613283906@nixpkgs.nixlore.dev>
In-Reply-To: <467809@nixpkgs.nixlore.dev>
References: <467809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/467809#issuecomment-3613283906
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No problem!

> Can you try to set hardware.nvidia.open = false;? Does that change anything?

Sure! I've tried  now and it made no difference.

> Can you set hardware.nvidia-container-toolkit.enable = true; and check if docker run -it --rm --device=nvidia.com/gpu=all nvcr.io/nvidia/tensorflow:25.02-tf2-py3 nvidia-smi works for you?

Yep, that works just fine. I had it enabled previously and turned it off to see if it made any difference. Sadly, it's of little use to me, since gitlab-runner doesn't work with the CDI device syntax.

> Lastly, I understand you are running rootful docker (--gpus only works in this mode), but just to rule out everything.

Indeed, I'm running docker in rootful mode. The setup used to work just fine in earlier NixOS versions. Unfortunately, I don't know how long ago it broke, since I found out that the CI workload I used to test the setup was changed to not use the GPU 🤦. I believe it worked just fine in 24.11, but I'm not sure it ever worked in 25.05.

Not sure how helpful it is, but I enabled debug logging in `nvidia-container-runtime/config.toml`:
```toml
[nvidia-container-runtime]
mode = "auto"
debug = "/var/log/nvidia-container-runtime.log"
```
Running `tail -f /var/log/nvidia-container-runtime.log | jq -r '.msg'` I then got the following when attempting a `docker run ...`:
```
Using OCI specification file path: /var/run/docker/containerd/daemon/io.containerd.runtime.v2.task/moby/458b71383943ff5371ebeb56447246c610cf207812b236aaa5041c4461b6fe57/config.json
Auto-detected mode as 'jit-cdi'
Using requested mode 'jit-cdi'
Failed to load ldcache: open /etc/ld.so.cache: no such file or directory
Using /run/opengl-driver/lib/libnvidia-ml.so.1
Failed to load ldcache: open /etc/ld.so.cache: no such file or directory
Using /run/opengl-driver/lib/libnvidia-sandboxutils.so.1
Failed to init nvsandboxutils: unknown return value: 11; ignoring
Auto-detected mode as 'nvml'
Selecting /dev/nvidia0 as /dev/nvidia0
Selecting /dev/dri/card0 as /dev/dri/card0
Could not locate /dev/dri/controlD64: pattern /dev/dri/controlD64 not found
Selecting /dev/dri/renderD128 as /dev/dri/renderD128
Selecting /dev/nvidia0 as /dev/nvidia0
Selecting /dev/dri/card0 as /dev/dri/card0
Could not locate /dev/dri/controlD64: pattern /dev/dri/controlD64 not found
Selecting /dev/dri/renderD128 as /dev/dri/renderD128
Failed to load ldcache: open /etc/ld.so.cache: no such file or directory
Failed to load ldcache: open /etc/ld.so.cache: no such file or directory
Using driver version 580.105.08
Selecting /dev/nvidia-modeset as /dev/nvidia-modeset
Selecting /dev/nvidia-uvm-tools as /dev/nvidia-uvm-tools
Selecting /dev/nvidia-uvm as /dev/nvidia-uvm
Selecting /dev/nvidiactl as /dev/nvidiactl
Could not locate libnvidia-egl-gbm.so.*.*: dlopen libnvidia-egl-gbm.so.*.* failed
pattern libnvidia-egl-gbm.so.*.* not found
libnvidia-egl-gbm.so.*.*: not found
Could not locate libnvidia-egl-wayland.so.*.*: dlopen libnvidia-egl-wayland.so.*.* failed
pattern libnvidia-egl-wayland.so.*.* not found
libnvidia-egl-wayland.so.*.*: not found
Selecting /run/opengl-driver/lib/libnvidia-allocator.so.580.105.08 as /run/opengl-driver/lib/libnvidia-allocator.so.580.105.08
Could not locate libnvidia-vulkan-producer.so.580.105.08: dlopen libnvidia-vulkan-producer.so.580.105.08 failed
pattern libnvidia-vulkan-producer.so.580.105.08 not found
libnvidia-vulkan-producer.so.580.105.08: not found
Could not locate nvidia_drv.so: pattern nvidia_drv.so not found
Could not locate libglxserver_nvidia.so.580.105.08: pattern libglxserver_nvidia.so.580.105.08 not found
Could not locate glvnd/egl_vendor.d/10_nvidia.json: pattern glvnd/egl_vendor.d/10_nvidia.json not found
Selecting /etc/egl/egl_external_platform.d/15_nvidia_gbm.json as /etc/egl/egl_external_platform.d/15_nvidia_gbm.json
Selecting /etc/egl/egl_external_platform.d/10_nvidia_wayland.json as /etc/egl/egl_external_platform.d/10_nvidia_wayland.json
Could not locate nvidia/nvoptix.bin: pattern nvidia/nvoptix.bin not found
Could not locate X11/xorg.conf.d/10-nvidia.conf: pattern X11/xorg.conf.d/10-nvidia.conf not found
Could not locate X11/xorg.conf.d/nvidia-drm-outputclass.conf: pattern X11/xorg.conf.d/nvidia-drm-outputclass.conf not found
Could not locate vulkan/icd.d/nvidia_icd.json: pattern vulkan/icd.d/nvidia_icd.json not found
pattern vulkan/icd.d/nvidia_icd.json not found
Could not locate vulkan/icd.d/nvidia_layers.json: pattern vulkan/icd.d/nvidia_layers.json not found
pattern vulkan/icd.d/nvidia_layers.json not found
Could not locate vulkan/implicit_layer.d/nvidia_layers.json: pattern vulkan/implicit_layer.d/nvidia_layers.json not found
pattern vulkan/implicit_layer.d/nvidia_layers.json not found
Could not locate vulkan/icd.d/nvidia_icd.x86_64.json: pattern vulkan/icd.d/nvidia_icd.x86_64.json not found
pattern vulkan/icd.d/nvidia_icd.x86_64.json not found
Selecting /nix/store/z4167i8k8jbg4i9dfrvr81n2jq49vgrw-nvidia-x11-580.105.08-6.12.60/lib/libEGL_nvidia.so.580.105.08 as /nix/store/z4167i8k8jbg4i9dfrvr81n2jq49vgrw-nvidia-x11-580.105.08-6.12.60/lib/libEGL_nvidia.so.580.105.08
Selecting /nix/store/z4167i8k8jbg4i9dfrvr81n2jq49vgrw-nvidia-x11-580.105.08-6.12.60/lib/libGLESv1_CM_nvidia.so.580.105.08 as /nix/store/z4167i8k8jbg4i9dfrvr81n2jq49vgrw-nvidia-x11-580.105.08-6.12.60/lib/libGLESv1_CM_nvidia.so.580.105.08
Selecting /nix/store/z4167i8k8jbg4i9dfrvr81n2jq49vgrw-nvidia-x11-580.105.08-6.12.60/lib/libGLESv2_nvidia.so.580.105.08 as /nix/store/z4167i8k8jbg4i9dfrvr81n2jq49vgrw-nvidia-x11-580.105.08-6.12.60/lib/libGLESv2_nvidia.so.580.105.08
Selecting /nix/store/z4167i8k8jbg4i9dfrvr81n2jq49vgrw-nvidia-x11-580.105.08-6.12.60/lib/libGLX_nvidia.so.580.105.08 as /nix/store/z4167i8k8jbg4i9dfrvr81n2jq49vgrw-nvidia-x11-580.105.08-6.12.60/lib/libGLX_nvidia.so.580.105.08
Selecting /nix/store/z4167i8k8jbg4i9dfrvr81n2jq49vgrw-nvidia-x11-580.105.08-6.12.60/lib/libcuda.so.580.105.08 as /nix/store/z4167i8k8jbg4i9dfrvr81n2jq49vgrw-nvidia-x11-580.105.08-6.12.60/lib/libcuda.so.580.105.08
Selecting /nix/store/z4167i8k8jbg4i9dfrvr81n2jq49vgrw-nvidia-x11-580.105.08-6.12.60/lib/libcudadebugger.so.580.105.08 as /nix/store/z4167i8k8jbg4i9dfrvr81n2jq49vgrw-nvidia-x11-580.105.08-6.12.60/lib/libcudadebugger.so.580.105.08
Selecting /nix/store/z4167i8k8jbg4i9dfrvr81n2jq49vgrw-nvidia-x11-580.105.08-6.12.60/lib/libglxserver_nvidia.so.580.105.08 as /nix/store/z4167i8k8jbg4i9dfrvr81n2jq49vgrw-nvidia-x11-580.105.08-6.12.60/lib/libglxserver_nvidia.so.580.105.08
Selecting /nix/store/z4167i8k8jbg4i9dfrvr81n2jq49vgrw-nvidia-x11-580.105.08-6.12.60/lib/libnvcuvid.so.580.105.08 as /nix/store/z4167i8k8jbg4i9dfrvr81n2jq49vgrw-nvidia-x11-580.105.08-6.12.60/lib/libnvcuvid.so.580.105.08
Selecting /nix/store/z4167i8k8jbg4i9dfrvr81n2jq49vgrw-nvidia-x11-580.105.08-6.12.60/lib/libnvidia-allocator.so.580.105.08 as /nix/store/z4167i8k8jbg4i9dfrvr81n2jq49vgrw-nvidia-x11-580.105.08-6.12.60/lib/libnvidia-allocator.so.580.105.08
Selecting /nix/store/z4167i8k8jbg4i9dfrvr81n2jq49vgrw-nvidia-x11-580.105.08-6.12.60/lib/libnvidia-cfg.so.580.105.08 as /nix/store/z4167i8k8jbg4i9dfrvr81n2jq49vgrw-nvidia-x11-580.105.08-6.12.60/lib/libnvidia-cfg.so.580.105.08
Selecting /nix/store/z4167i8k8jbg4i9dfrvr81n2jq49vgrw-nvidia-x11-580.105.08-6.12.60/lib/libnvidia-eglcore.so.580.105.08 as /nix/store/z4167i8k8jbg4i9dfrvr81n2jq49vgrw-nvidia-x11-580.105.08-6.12.60/lib/libnvidia-eglcore.so.580.105.08
Selecting /nix/store/z4167i8k8jbg4i9dfrvr81n2jq49vgrw-nvidia-x11-580.105.08-6.12.60/lib/libnvidia-encode.so.580.105.08 as /nix/store/z4167i8k8jbg4i9dfrvr81n2jq49vgrw-nvidia-x11-580.105.08-6.12.60/lib/libnvidia-encode.so.580.105.08
Selecting /nix/store/z4167i8k8jbg4i9dfrvr81n2jq49vgrw-nvidia-x11-580.105.08-6.12.60/lib/libnvidia-fbc.so.580.105.08 as /nix/store/z4167i8k8jbg4i9dfrvr81n2jq49vgrw-nvidia-x11-580.105.08-6.12.60/lib/libnvidia-fbc.so.580.105.08
Selecting /nix/store/z4167i8k8jbg4i9dfrvr81n2jq49vgrw-nvidia-x11-580.105.08-6.12.60/lib/libnvidia-glcore.so.580.105.08 as /nix/store/z4167i8k8jbg4i9dfrvr81n2jq49vgrw-nvidia-x11-580.105.08-6.12.60/lib/libnvidia-glcore.so.580.105.08
Selecting /nix/store/z4167i8k8jbg4i9dfrvr81n2jq49vgrw-nvidia-x11-580.105.08-6.12.60/lib/libnvidia-glsi.so.580.105.08 as /nix/store/z4167i8k8jbg4i9dfrvr81n2jq49vgrw-nvidia-x11-580.105.08-6.12.60/lib/libnvidia-glsi.so.580.105.08
Selecting /nix/store/z4167i8k8jbg4i9dfrvr81n2jq49vgrw-nvidia-x11-580.105.08-6.12.60/lib/libnvidia-glvkspirv.so.580.105.08 as /nix/store/z4167i8k8jbg4i9dfrvr81n2jq49vgrw-nvidia-x11-580.105.08-6.12.60/lib/libnvidia-glvkspirv.so.580.105.08
Selecting /nix/store/z4167i8k8jbg4i9dfrvr81n2jq49vgrw-nvidia-x11-580.105.08-6.12.60/lib/libnvidia-gpucomp.so.580.105.08 as /nix/store/z4167i8k8jbg4i9dfrvr81n2jq49vgrw-nvidia-x11-580.105.08-6.12.60/lib/libnvidia-gpucomp.so.580.105.08
Selecting /nix/store/z4167i8k8jbg4i9dfrvr81n2jq49vgrw-nvidia-x11-580.105.08-6.12.60/lib/libnvidia-ml.so.580.105.08 as /nix/store/z4167i8k8jbg4i9dfrvr81n2jq49vgrw-nvidia-x11-580.105.08-6.12.60/lib/libnvidia-ml.so.580.105.08
Selecting /nix/store/z4167i8k8jbg4i9dfrvr81n2jq49vgrw-nvidia-x11-580.105.08-6.12.60/lib/libnvidia-ngx.so.580.105.08 as /nix/store/z4167i8k8jbg4i9dfrvr81n2jq49vgrw-nvidia-x11-580.105.08-6.12.60/lib/libnvidia-ngx.so.580.105.08
Selecting /nix/store/z4167i8k8jbg4i9dfrvr81n2jq49vgrw-nvidia-x11-580.105.08-6.12.60/lib/libnvidia-nvvm.so.580.105.08 as /nix/store/z4167i8k8jbg4i9dfrvr81n2jq49vgrw-nvidia-x11-580.105.08-6.12.60/lib/libnvidia-nvvm.so.580.105.08
Selecting /nix/store/z4167i8k8jbg4i9dfrvr81n2jq49vgrw-nvidia-x11-580.105.08-6.12.60/lib/libnvidia-opencl.so.580.105.08 as /nix/store/z4167i8k8jbg4i9dfrvr81n2jq49vgrw-nvidia-x11-580.105.08-6.12.60/lib/libnvidia-opencl.so.580.105.08
Selecting /nix/store/z4167i8k8jbg4i9dfrvr81n2jq49vgrw-nvidia-x11-580.105.08-6.12.60/lib/libnvidia-opticalflow.so.580.105.08 as /nix/store/z4167i8k8jbg4i9dfrvr81n2jq49vgrw-nvidia-x11-580.105.08-6.12.60/lib/libnvidia-opticalflow.so.580.105.08
Selecting /nix/store/z4167i8k8jbg4i9dfrvr81n2jq49vgrw-nvidia-x11-580.105.08-6.12.60/lib/libnvidia-pkcs11-openssl3.so.580.105.08 as /nix/store/z4167i8k8jbg4i9dfrvr81n2jq49vgrw-nvidia-x11-580.105.08-6.12.60/lib/libnvidia-pkcs11-openssl3.so.580.105.08
Selecting /nix/store/z4167i8k8jbg4i9dfrvr81n2jq49vgrw-nvidia-x11-580.105.08-6.12.60/lib/libnvidia-present.so.580.105.08 as /nix/store/z4167i8k8jbg4i9dfrvr81n2jq49vgrw-nvidia-x11-580.105.08-6.12.60/lib/libnvidia-present.so.580.105.08
Selecting /nix/store/z4167i8k8jbg4i9dfrvr81n2jq49vgrw-nvidia-x11-580.105.08-6.12.60/lib/libnvidia-ptxjitcompiler.so.580.105.08 as /nix/store/z4167i8k8jbg4i9dfrvr81n2jq49vgrw-nvidia-x11-580.105.08-6.12.60/lib/libnvidia-ptxjitcompiler.so.580.105.08
Selecting /nix/store/z4167i8k8jbg4i9dfrvr81n2jq49vgrw-nvidia-x11-580.105.08-6.12.60/lib/libnvidia-rtcore.so.580.105.08 as /nix/store/z4167i8k8jbg4i9dfrvr81n2jq49vgrw-nvidia-x11-580.105.08-6.12.60/lib/libnvidia-rtcore.so.580.105.08
Selecting /nix/store/z4167i8k8jbg4i9dfrvr81n2jq49vgrw-nvidia-x11-580.105.08-6.12.60/lib/libnvidia-sandboxutils.so.580.105.08 as /nix/store/z4167i8k8jbg4i9dfrvr81n2jq49vgrw-nvidia-x11-580.105.08-6.12.60/lib/libnvidia-sandboxutils.so.580.105.08
Selecting /nix/store/z4167i8k8jbg4i9dfrvr81n2jq49vgrw-nvidia-x11-580.105.08-6.12.60/lib/libnvidia-tls.so.580.105.08 as /nix/store/z4167i8k8jbg4i9dfrvr81n2jq49vgrw-nvidia-x11-580.105.08-6.12.60/lib/libnvidia-tls.so.580.105.08
Selecting /nix/store/z4167i8k8jbg4i9dfrvr81n2jq49vgrw-nvidia-x11-580.105.08-6.12.60/lib/libnvidia-vksc-core.so.580.105.08 as /nix/store/z4167i8k8jbg4i9dfrvr81n2jq49vgrw-nvidia-x11-580.105.08-6.12.60/lib/libnvidia-vksc-core.so.580.105.08
Selecting /nix/store/z4167i8k8jbg4i9dfrvr81n2jq49vgrw-nvidia-x11-580.105.08-6.12.60/lib/libnvoptix.so.580.105.08 as /nix/store/z4167i8k8jbg4i9dfrvr81n2jq49vgrw-nvidia-x11-580.105.08-6.12.60/lib/libnvoptix.so.580.105.08
Selecting /nix/store/z4167i8k8jbg4i9dfrvr81n2jq49vgrw-nvidia-x11-580.105.08-6.12.60/lib/vdpau/libvdpau_nvidia.so.580.105.08 as /nix/store/z4167i8k8jbg4i9dfrvr81n2jq49vgrw-nvidia-x11-580.105.08-6.12.60/lib/vdpau/libvdpau_nvidia.so.580.105.08
Selecting /run/nvidia-persistenced/socket as /run/nvidia-persistenced/socket
Could not locate /nvidia-fabricmanager/socket: pattern /nvidia-fabricmanager/socket not found
Could not locate /tmp/nvidia-mps: pattern /tmp/nvidia-mps not found
Selecting /nix/store/y3rpjks2x0397xl64j4s4slw2hwjgvwh-firmware/lib/firmware/nvidia/580.105.08/gsp_ga10x.bin as /nix/store/y3rpjks2x0397xl64j4s4slw2hwjgvwh-firmware/lib/firmware/nvidia/580.105.08/gsp_ga10x.bin
Selecting /nix/store/y3rpjks2x0397xl64j4s4slw2hwjgvwh-firmware/lib/firmware/nvidia/580.105.08/gsp_tu10x.bin as /nix/store/y3rpjks2x0397xl64j4s4slw2hwjgvwh-firmware/lib/firmware/nvidia/580.105.08/gsp_tu10x.bin
Could not locate nvidia-smi: pattern nvidia-smi not found
Could not locate nvidia-debugdump: pattern nvidia-debugdump not found
Could not locate nvidia-persistenced: pattern nvidia-persistenced not found
Could not locate nvidia-cuda-mps-control: pattern nvidia-cuda-mps-control not found
Could not locate nvidia-cuda-mps-server: pattern nvidia-cuda-mps-server not found
Could not locate nvidia-imex: pattern nvidia-imex not found
Could not locate nvidia-imex-ctl: pattern nvidia-imex-ctl not found
Could not locate nvidia_drv.so: pattern nvidia_drv.so not found
Could not locate libglxserver_nvidia.so.580.105.08: pattern libglxserver_nvidia.so.580.105.08 not found
Failed to load ldcache: open /etc/ld.so.cache: no such file or directory
Using /run/opengl-driver/lib/libnvidia-ml.so.1
Failed to load ldcache: open /etc/ld.so.cache: no such file or directory
Using /run/opengl-driver/lib/libnvidia-sandboxutils.so.1
Failed to init nvsandboxutils: unknown return value: 11; ignoring
Auto-detected mode as 'nvml'
Selecting /dev/nvidia0 as /dev/nvidia0
Selecting /dev/dri/card0 as /dev/dri/card0
Could not locate /dev/dri/controlD64: pattern /dev/dri/controlD64 not found
Selecting /dev/dri/renderD128 as /dev/dri/renderD128
Selecting /dev/nvidia0 as /dev/nvidia0
Selecting /dev/dri/card0 as /dev/dri/card0
Could not locate /dev/dri/controlD64: pattern /dev/dri/controlD64 not found
Selecting /dev/dri/renderD128 as /dev/dri/renderD128
Failed to load ldcache: open /etc/ld.so.cache: no such file or directory
Failed to load ldcache: open /etc/ld.so.cache: no such file or directory
Using driver version 580.105.08
Selecting /dev/nvidia-modeset as /dev/nvidia-modeset
Selecting /dev/nvidia-uvm-tools as /dev/nvidia-uvm-tools
Selecting /dev/nvidia-uvm as /dev/nvidia-uvm
Selecting /dev/nvidiactl as /dev/nvidiactl
Could not locate libnvidia-egl-gbm.so.*.*: dlopen libnvidia-egl-gbm.so.*.* failed
pattern libnvidia-egl-gbm.so.*.* not found
libnvidia-egl-gbm.so.*.*: not found
Could not locate libnvidia-egl-wayland.so.*.*: dlopen libnvidia-egl-wayland.so.*.* failed
pattern libnvidia-egl-wayland.so.*.* not found
libnvidia-egl-wayland.so.*.*: not found
Selecting /run/opengl-driver/lib/libnvidia-allocator.so.580.105.08 as /run/opengl-driver/lib/libnvidia-allocator.so.580.105.08
Could not locate libnvidia-vulkan-producer.so.580.105.08: dlopen libnvidia-vulkan-producer.so.580.105.08 failed
pattern libnvidia-vulkan-producer.so.580.105.08 not found
libnvidia-vulkan-producer.so.580.105.08: not found
Could not locate nvidia_drv.so: pattern nvidia_drv.so not found
Could not locate libglxserver_nvidia.so.580.105.08: pattern libglxserver_nvidia.so.580.105.08 not found
Could not locate glvnd/egl_vendor.d/10_nvidia.json: pattern glvnd/egl_vendor.d/10_nvidia.json not found
Selecting /etc/egl/egl_external_platform.d/15_nvidia_gbm.json as /etc/egl/egl_external_platform.d/15_nvidia_gbm.json
Selecting /etc/egl/egl_external_platform.d/10_nvidia_wayland.json as /etc/egl/egl_external_platform.d/10_nvidia_wayland.json
Could not locate nvidia/nvoptix.bin: pattern nvidia/nvoptix.bin not found
Could not locate X11/xorg.conf.d/10-nvidia.conf: pattern X11/xorg.conf.d/10-nvidia.conf not found
Could not locate X11/xorg.conf.d/nvidia-drm-outputclass.conf: pattern X11/xorg.conf.d/nvidia-drm-outputclass.conf not found
Could not locate vulkan/icd.d/nvidia_icd.json: pattern vulkan/icd.d/nvidia_icd.json not found
pattern vulkan/icd.d/nvidia_icd.json not found
Could not locate vulkan/icd.d/nvidia_layers.json: pattern vulkan/icd.d/nvidia_layers.json not found
pattern vulkan/icd.d/nvidia_layers.json not found
Could not locate vulkan/implicit_layer.d/nvidia_layers.json: pattern vulkan/implicit_layer.d/nvidia_layers.json not found
pattern vulkan/implicit_layer.d/nvidia_layers.json not found
Could not locate vulkan/icd.d/nvidia_icd.x86_64.json: pattern vulkan/icd.d/nvidia_icd.x86_64.json not found
pattern vulkan/icd.d/nvidia_icd.x86_64.json not found
Selecting /nix/store/z4167i8k8jbg4i9dfrvr81n2jq49vgrw-nvidia-x11-580.105.08-6.12.60/lib/libEGL_nvidia.so.580.105.08 as /nix/store/z4167i8k8jbg4i9dfrvr81n2jq49vgrw-nvidia-x11-580.105.08-6.12.60/lib/libEGL_nvidia.so.580.105.08
Selecting /nix/store/z4167i8k8jbg4i9dfrvr81n2jq49vgrw-nvidia-x11-580.105.08-6.12.60/lib/libGLESv1_CM_nvidia.so.580.105.08 as /nix/store/z4167i8k8jbg4i9dfrvr81n2jq49vgrw-nvidia-x11-580.105.08-6.12.60/lib/libGLESv1_CM_nvidia.so.580.105.08
Selecting /nix/store/z4167i8k8jbg4i9dfrvr81n2jq49vgrw-nvidia-x11-580.105.08-6.12.60/lib/libGLESv2_nvidia.so.580.105.08 as /nix/store/z4167i8k8jbg4i9dfrvr81n2jq49vgrw-nvidia-x11-580.105.08-6.12.60/lib/libGLESv2_nvidia.so.580.105.08
Selecting /nix/store/z4167i8k8jbg4i9dfrvr81n2jq49vgrw-nvidia-x11-580.105.08-6.12.60/lib/libGLX_nvidia.so.580.105.08 as /nix/store/z4167i8k8jbg4i9dfrvr81n2jq49vgrw-nvidia-x11-580.105.08-6.12.60/lib/libGLX_nvidia.so.580.105.08
Selecting /nix/store/z4167i8k8jbg4i9dfrvr81n2jq49vgrw-nvidia-x11-580.105.08-6.12.60/lib/libcuda.so.580.105.08 as /nix/store/z4167i8k8jbg4i9dfrvr81n2jq49vgrw-nvidia-x11-580.105.08-6.12.60/lib/libcuda.so.580.105.08
Selecting /nix/store/z4167i8k8jbg4i9dfrvr81n2jq49vgrw-nvidia-x11-580.105.08-6.12.60/lib/libcudadebugger.so.580.105.08 as /nix/store/z4167i8k8jbg4i9dfrvr81n2jq49vgrw-nvidia-x11-580.105.08-6.12.60/lib/libcudadebugger.so.580.105.08
Selecting /nix/store/z4167i8k8jbg4i9dfrvr81n2jq49vgrw-nvidia-x11-580.105.08-6.12.60/lib/libglxserver_nvidia.so.580.105.08 as /nix/store/z4167i8k8jbg4i9dfrvr81n2jq49vgrw-nvidia-x11-580.105.08-6.12.60/lib/libglxserver_nvidia.so.580.105.08
Selecting /nix/store/z4167i8k8jbg4i9dfrvr81n2jq49vgrw-nvidia-x11-580.105.08-6.12.60/lib/libnvcuvid.so.580.105.08 as /nix/store/z4167i8k8jbg4i9dfrvr81n2jq49vgrw-nvidia-x11-580.105.08-6.12.60/lib/libnvcuvid.so.580.105.08
Selecting /nix/store/z4167i8k8jbg4i9dfrvr81n2jq49vgrw-nvidia-x11-580.105.08-6.12.60/lib/libnvidia-allocator.so.580.105.08 as /nix/store/z4167i8k8jbg4i9dfrvr81n2jq49vgrw-nvidia-x11-580.105.08-6.12.60/lib/libnvidia-allocator.so.580.105.08
Selecting /nix/store/z4167i8k8jbg4i9dfrvr81n2jq49vgrw-nvidia-x11-580.105.08-6.12.60/lib/libnvidia-cfg.so.580.105.08 as /nix/store/z4167i8k8jbg4i9dfrvr81n2jq49vgrw-nvidia-x11-580.105.08-6.12.60/lib/libnvidia-cfg.so.580.105.08
Selecting /nix/store/z4167i8k8jbg4i9dfrvr81n2jq49vgrw-nvidia-x11-580.105.08-6.12.60/lib/libnvidia-eglcore.so.580.105.08 as /nix/store/z4167i8k8jbg4i9dfrvr81n2jq49vgrw-nvidia-x11-580.105.08-6.12.60/lib/libnvidia-eglcore.so.580.105.08
Selecting /nix/store/z4167i8k8jbg4i9dfrvr81n2jq49vgrw-nvidia-x11-580.105.08-6.12.60/lib/libnvidia-encode.so.580.105.08 as /nix/store/z4167i8k8jbg4i9dfrvr81n2jq49vgrw-nvidia-x11-580.105.08-6.12.60/lib/libnvidia-encode.so.580.105.08
Selecting /nix/store/z4167i8k8jbg4i9dfrvr81n2jq49vgrw-nvidia-x11-580.105.08-6.12.60/lib/libnvidia-fbc.so.580.105.08 as /nix/store/z4167i8k8jbg4i9dfrvr81n2jq49vgrw-nvidia-x11-580.105.08-6.12.60/lib/libnvidia-fbc.so.580.105.08
Selecting /nix/store/z4167i8k8jbg4i9dfrvr81n2jq49vgrw-nvidia-x11-580.105.08-6.12.60/lib/libnvidia-glcore.so.580.105.08 as /nix/store/z4167i8k8jbg4i9dfrvr81n2jq49vgrw-nvidia-x11-580.105.08-6.12.60/lib/libnvidia-glcore.so.580.105.08
Selecting /nix/store/z4167i8k8jbg4i9dfrvr81n2jq49vgrw-nvidia-x11-580.105.08-6.12.60/lib/libnvidia-glsi.so.580.105.08 as /nix/store/z4167i8k8jbg4i9dfrvr81n2jq49vgrw-nvidia-x11-580.105.08-6.12.60/lib/libnvidia-glsi.so.580.105.08
Selecting /nix/store/z4167i8k8jbg4i9dfrvr81n2jq49vgrw-nvidia-x11-580.105.08-6.12.60/lib/libnvidia-glvkspirv.so.580.105.08 as /nix/store/z4167i8k8jbg4i9dfrvr81n2jq49vgrw-nvidia-x11-580.105.08-6.12.60/lib/libnvidia-glvkspirv.so.580.105.08
Selecting /nix/store/z4167i8k8jbg4i9dfrvr81n2jq49vgrw-nvidia-x11-580.105.08-6.12.60/lib/libnvidia-gpucomp.so.580.105.08 as /nix/store/z4167i8k8jbg4i9dfrvr81n2jq49vgrw-nvidia-x11-580.105.08-6.12.60/lib/libnvidia-gpucomp.so.580.105.08
Selecting /nix/store/z4167i8k8jbg4i9dfrvr81n2jq49vgrw-nvidia-x11-580.105.08-6.12.60/lib/libnvidia-ml.so.580.105.08 as /nix/store/z4167i8k8jbg4i9dfrvr81n2jq49vgrw-nvidia-x11-580.105.08-6.12.60/lib/libnvidia-ml.so.580.105.08
Selecting /nix/store/z4167i8k8jbg4i9dfrvr81n2jq49vgrw-nvidia-x11-580.105.08-6.12.60/lib/libnvidia-ngx.so.580.105.08 as /nix/store/z4167i8k8jbg4i9dfrvr81n2jq49vgrw-nvidia-x11-580.105.08-6.12.60/lib/libnvidia-ngx.so.580.105.08
Selecting /nix/store/z4167i8k8jbg4i9dfrvr81n2jq49vgrw-nvidia-x11-580.105.08-6.12.60/lib/libnvidia-nvvm.so.580.105.08 as /nix/store/z4167i8k8jbg4i9dfrvr81n2jq49vgrw-nvidia-x11-580.105.08-6.12.60/lib/libnvidia-nvvm.so.580.105.08
Selecting /nix/store/z4167i8k8jbg4i9dfrvr81n2jq49vgrw-nvidia-x11-580.105.08-6.12.60/lib/libnvidia-opencl.so.580.105.08 as /nix/store/z4167i8k8jbg4i9dfrvr81n2jq49vgrw-nvidia-x11-580.105.08-6.12.60/lib/libnvidia-opencl.so.580.105.08
Selecting /nix/store/z4167i8k8jbg4i9dfrvr81n2jq49vgrw-nvidia-x11-580.105.08-6.12.60/lib/libnvidia-opticalflow.so.580.105.08 as /nix/store/z4167i8k8jbg4i9dfrvr81n2jq49vgrw-nvidia-x11-580.105.08-6.12.60/lib/libnvidia-opticalflow.so.580.105.08
Selecting /nix/store/z4167i8k8jbg4i9dfrvr81n2jq49vgrw-nvidia-x11-580.105.08-6.12.60/lib/libnvidia-pkcs11-openssl3.so.580.105.08 as /nix/store/z4167i8k8jbg4i9dfrvr81n2jq49vgrw-nvidia-x11-580.105.08-6.12.60/lib/libnvidia-pkcs11-openssl3.so.580.105.08
Selecting /nix/store/z4167i8k8jbg4i9dfrvr81n2jq49vgrw-nvidia-x11-580.105.08-6.12.60/lib/libnvidia-present.so.580.105.08 as /nix/store/z4167i8k8jbg4i9dfrvr81n2jq49vgrw-nvidia-x11-580.105.08-6.12.60/lib/libnvidia-present.so.580.105.08
Selecting /nix/store/z4167i8k8jbg4i9dfrvr81n2jq49vgrw-nvidia-x11-580.105.08-6.12.60/lib/libnvidia-ptxjitcompiler.so.580.105.08 as /nix/store/z4167i8k8jbg4i9dfrvr81n2jq49vgrw-nvidia-x11-580.105.08-6.12.60/lib/libnvidia-ptxjitcompiler.so.580.105.08
Selecting /nix/store/z4167i8k8jbg4i9dfrvr81n2jq49vgrw-nvidia-x11-580.105.08-6.12.60/lib/libnvidia-rtcore.so.580.105.08 as /nix/store/z4167i8k8jbg4i9dfrvr81n2jq49vgrw-nvidia-x11-580.105.08-6.12.60/lib/libnvidia-rtcore.so.580.105.08
Selecting /nix/store/z4167i8k8jbg4i9dfrvr81n2jq49vgrw-nvidia-x11-580.105.08-6.12.60/lib/libnvidia-sandboxutils.so.580.105.08 as /nix/store/z4167i8k8jbg4i9dfrvr81n2jq49vgrw-nvidia-x11-580.105.08-6.12.60/lib/libnvidia-sandboxutils.so.580.105.08
Selecting /nix/store/z4167i8k8jbg4i9dfrvr81n2jq49vgrw-nvidia-x11-580.105.08-6.12.60/lib/libnvidia-tls.so.580.105.08 as /nix/store/z4167i8k8jbg4i9dfrvr81n2jq49vgrw-nvidia-x11-580.105.08-6.12.60/lib/libnvidia-tls.so.580.105.08
Selecting /nix/store/z4167i8k8jbg4i9dfrvr81n2jq49vgrw-nvidia-x11-580.105.08-6.12.60/lib/libnvidia-vksc-core.so.580.105.08 as /nix/store/z4167i8k8jbg4i9dfrvr81n2jq49vgrw-nvidia-x11-580.105.08-6.12.60/lib/libnvidia-vksc-core.so.580.105.08
Selecting /nix/store/z4167i8k8jbg4i9dfrvr81n2jq49vgrw-nvidia-x11-580.105.08-6.12.60/lib/libnvoptix.so.580.105.08 as /nix/store/z4167i8k8jbg4i9dfrvr81n2jq49vgrw-nvidia-x11-580.105.08-6.12.60/lib/libnvoptix.so.580.105.08
Selecting /nix/store/z4167i8k8jbg4i9dfrvr81n2jq49vgrw-nvidia-x11-580.105.08-6.12.60/lib/vdpau/libvdpau_nvidia.so.580.105.08 as /nix/store/z4167i8k8jbg4i9dfrvr81n2jq49vgrw-nvidia-x11-580.105.08-6.12.60/lib/vdpau/libvdpau_nvidia.so.580.105.08
Selecting /run/nvidia-persistenced/socket as /run/nvidia-persistenced/socket
Could not locate /nvidia-fabricmanager/socket: pattern /nvidia-fabricmanager/socket not found
Could not locate /tmp/nvidia-mps: pattern /tmp/nvidia-mps not found
Selecting /nix/store/y3rpjks2x0397xl64j4s4slw2hwjgvwh-firmware/lib/firmware/nvidia/580.105.08/gsp_ga10x.bin as /nix/store/y3rpjks2x0397xl64j4s4slw2hwjgvwh-firmware/lib/firmware/nvidia/580.105.08/gsp_ga10x.bin
Selecting /nix/store/y3rpjks2x0397xl64j4s4slw2hwjgvwh-firmware/lib/firmware/nvidia/580.105.08/gsp_tu10x.bin as /nix/store/y3rpjks2x0397xl64j4s4slw2hwjgvwh-firmware/lib/firmware/nvidia/580.105.08/gsp_tu10x.bin
Could not locate nvidia-smi: pattern nvidia-smi not found
Could not locate nvidia-debugdump: pattern nvidia-debugdump not found
Could not locate nvidia-persistenced: pattern nvidia-persistenced not found
Could not locate nvidia-cuda-mps-control: pattern nvidia-cuda-mps-control not found
Could not locate nvidia-cuda-mps-server: pattern nvidia-cuda-mps-server not found
Could not locate nvidia-imex: pattern nvidia-imex not found
Could not locate nvidia-imex-ctl: pattern nvidia-imex-ctl not found
Could not locate nvidia_drv.so: pattern nvidia_drv.so not found
Could not locate libglxserver_nvidia.so.580.105.08: pattern libglxserver_nvidia.so.580.105.08 not found
```

I fixed the obvious issues of not finding basic binaries (by adding `(lib.getOutput "bin" config.hardware.nvidia.package)` to `virtualisation.docker.extraPackages`) and the xorg driver (by also copying the xorg directory to the default output's `lib` directory) but neither change made any difference.
