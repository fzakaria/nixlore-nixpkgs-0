From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia-container-toolkit: skip create-symlinks hook on CDI generation
Date: Sun, 10 Aug 2025 18:32:07 +0000
Message-ID: <432580.c3172816876@nixpkgs.nixlore.dev>
In-Reply-To: <432580@nixpkgs.nixlore.dev>
References: <432580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432580#issuecomment-3172816876
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `ldconfig` being reported by the container without the hooks is incomplete:

```diff
--- without-create-symlinks-hook.txt     2025-08-10 20:23:26.789297681 +0200
+++ with-create-symlinks-hook.txt     2025-08-10 20:26:40.749987359 +0200
@@ -1,8 +1,9 @@
-150 libs found in cache `/etc/ld.so.cache'
+183 libs found in cache `/etc/ld.so.cache'
        libzstd.so.1 (libc6,x86-64) => /lib/x86_64-linux-gnu/libzstd.so.1
        libz.so.1 (libc6,x86-64) => /lib/x86_64-linux-gnu/libz.so.1
        libxxhash.so.0 (libc6,x86-64) => /lib/x86_64-linux-gnu/libxxhash.so.0
        libvdpau_nvidia.so.1 (libc6,x86-64) => /nix/store/dld8a5q2bw5znfwha3x0xfw6b6mpvnw2-nvidia-x11-570.181-6.12.41/lib/vdpau/libvdpau_nvidia.so.1
+       libvdpau_nvidia.so (libc6,x86-64) => /nix/store/dld8a5q2bw5znfwha3x0xfw6b6mpvnw2-nvidia-x11-570.181-6.12.41/lib/vdpau/libvdpau_nvidia.so
        libuuid.so.1 (libc6,x86-64) => /lib/x86_64-linux-gnu/libuuid.so.1
        libutil.so.1 (libc6,x86-64) => /lib/x86_64-linux-gnu/libutil.so.1
        libutil.so.1 (libc6,x86-64) => /nix/store/lmn7lwydprqibdkghw7wgcn21yhllz13-glibc-2.40-66/lib/libutil.so.1
@@ -44,32 +45,57 @@
        libpam_misc.so.0 (libc6,x86-64) => /lib/x86_64-linux-gnu/libpam_misc.so.0
        libpam.so.0 (libc6,x86-64) => /lib/x86_64-linux-gnu/libpam.so.0
        libnvoptix.so.1 (libc6,x86-64) => /nix/store/dld8a5q2bw5znfwha3x0xfw6b6mpvnw2-nvidia-x11-570.181-6.12.41/lib/libnvoptix.so.1
+       libnvoptix.so (libc6,x86-64) => /nix/store/dld8a5q2bw5znfwha3x0xfw6b6mpvnw2-nvidia-x11-570.181-6.12.41/lib/libnvoptix.so
        libnvidia-vksc-core.so.1 (libc6,x86-64) => /nix/store/dld8a5q2bw5znfwha3x0xfw6b6mpvnw2-nvidia-x11-570.181-6.12.41/lib/libnvidia-vksc-core.so.1
+       libnvidia-vksc-core.so (libc6,x86-64) => /nix/store/dld8a5q2bw5znfwha3x0xfw6b6mpvnw2-nvidia-x11-570.181-6.12.41/lib/libnvidia-vksc-core.so
        libnvidia-tls.so.570.181 (libc6,x86-64) => /nix/store/dld8a5q2bw5znfwha3x0xfw6b6mpvnw2-nvidia-x11-570.181-6.12.41/lib/libnvidia-tls.so.570.181
+       libnvidia-tls.so (libc6,x86-64) => /nix/store/dld8a5q2bw5znfwha3x0xfw6b6mpvnw2-nvidia-x11-570.181-6.12.41/lib/libnvidia-tls.so
        libnvidia-sandboxutils.so.1 (libc6,x86-64) => /nix/store/dld8a5q2bw5znfwha3x0xfw6b6mpvnw2-nvidia-x11-570.181-6.12.41/lib/libnvidia-sandboxutils.so.1
+       libnvidia-sandboxutils.so (libc6,x86-64) => /nix/store/dld8a5q2bw5znfwha3x0xfw6b6mpvnw2-nvidia-x11-570.181-6.12.41/lib/libnvidia-sandboxutils.so
        libnvidia-rtcore.so.570.181 (libc6,x86-64) => /nix/store/dld8a5q2bw5znfwha3x0xfw6b6mpvnw2-nvidia-x11-570.181-6.12.41/lib/libnvidia-rtcore.so.570.181
+       libnvidia-rtcore.so (libc6,x86-64) => /nix/store/dld8a5q2bw5znfwha3x0xfw6b6mpvnw2-nvidia-x11-570.181-6.12.41/lib/libnvidia-rtcore.so
        libnvidia-ptxjitcompiler.so.1 (libc6,x86-64) => /nix/store/dld8a5q2bw5znfwha3x0xfw6b6mpvnw2-nvidia-x11-570.181-6.12.41/lib/libnvidia-ptxjitcompiler.so.1
+       libnvidia-ptxjitcompiler.so (libc6,x86-64) => /nix/store/dld8a5q2bw5znfwha3x0xfw6b6mpvnw2-nvidia-x11-570.181-6.12.41/lib/libnvidia-ptxjitcompiler.so
        libnvidia-pkcs11-openssl3.so.570.181 (libc6,x86-64) => /nix/store/dld8a5q2bw5znfwha3x0xfw6b6mpvnw2-nvidia-x11-570.181-6.12.41/lib/libnvidia-pkcs11-openssl3.so.570.181
+       libnvidia-pkcs11-openssl3.so (libc6,x86-64) => /nix/store/dld8a5q2bw5znfwha3x0xfw6b6mpvnw2-nvidia-x11-570.181-6.12.41/lib/libnvidia-pkcs11-openssl3.so
        libnvidia-opticalflow.so.1 (libc6,x86-64) => /nix/store/dld8a5q2bw5znfwha3x0xfw6b6mpvnw2-nvidia-x11-570.181-6.12.41/lib/libnvidia-opticalflow.so.1
+       libnvidia-opticalflow.so (libc6,x86-64) => /nix/store/dld8a5q2bw5znfwha3x0xfw6b6mpvnw2-nvidia-x11-570.181-6.12.41/lib/libnvidia-opticalflow.so
        libnvidia-opencl.so.1 (libc6,x86-64) => /nix/store/dld8a5q2bw5znfwha3x0xfw6b6mpvnw2-nvidia-x11-570.181-6.12.41/lib/libnvidia-opencl.so.1
+       libnvidia-opencl.so (libc6,x86-64) => /nix/store/dld8a5q2bw5znfwha3x0xfw6b6mpvnw2-nvidia-x11-570.181-6.12.41/lib/libnvidia-opencl.so
        libnvidia-nvvm.so.4 (libc6,x86-64) => /nix/store/dld8a5q2bw5znfwha3x0xfw6b6mpvnw2-nvidia-x11-570.181-6.12.41/lib/libnvidia-nvvm.so.4
+       libnvidia-nvvm.so (libc6,x86-64) => /nix/store/dld8a5q2bw5znfwha3x0xfw6b6mpvnw2-nvidia-x11-570.181-6.12.41/lib/libnvidia-nvvm.so
        libnvidia-ngx.so.1 (libc6,x86-64) => /nix/store/dld8a5q2bw5znfwha3x0xfw6b6mpvnw2-nvidia-x11-570.181-6.12.41/lib/libnvidia-ngx.so.1
+       libnvidia-ngx.so (libc6,x86-64) => /nix/store/dld8a5q2bw5znfwha3x0xfw6b6mpvnw2-nvidia-x11-570.181-6.12.41/lib/libnvidia-ngx.so
        libnvidia-ml.so.1 (libc6,x86-64) => /nix/store/dld8a5q2bw5znfwha3x0xfw6b6mpvnw2-nvidia-x11-570.181-6.12.41/lib/libnvidia-ml.so.1
+       libnvidia-ml.so (libc6,x86-64) => /nix/store/dld8a5q2bw5znfwha3x0xfw6b6mpvnw2-nvidia-x11-570.181-6.12.41/lib/libnvidia-ml.so
        libnvidia-gpucomp.so.570.181 (libc6,x86-64) => /nix/store/dld8a5q2bw5znfwha3x0xfw6b6mpvnw2-nvidia-x11-570.181-6.12.41/lib/libnvidia-gpucomp.so.570.181
+       libnvidia-gpucomp.so (libc6,x86-64) => /nix/store/dld8a5q2bw5znfwha3x0xfw6b6mpvnw2-nvidia-x11-570.181-6.12.41/lib/libnvidia-gpucomp.so
        libnvidia-glvkspirv.so.570.181 (libc6,x86-64) => /nix/store/dld8a5q2bw5znfwha3x0xfw6b6mpvnw2-nvidia-x11-570.181-6.12.41/lib/libnvidia-glvkspirv.so.570.181
+       libnvidia-glvkspirv.so (libc6,x86-64) => /nix/store/dld8a5q2bw5znfwha3x0xfw6b6mpvnw2-nvidia-x11-570.181-6.12.41/lib/libnvidia-glvkspirv.so
        libnvidia-glsi.so.570.181 (libc6,x86-64) => /nix/store/dld8a5q2bw5znfwha3x0xfw6b6mpvnw2-nvidia-x11-570.181-6.12.41/lib/libnvidia-glsi.so.570.181
+       libnvidia-glsi.so (libc6,x86-64) => /nix/store/dld8a5q2bw5znfwha3x0xfw6b6mpvnw2-nvidia-x11-570.181-6.12.41/lib/libnvidia-glsi.so
        libnvidia-glcore.so.570.181 (libc6,x86-64) => /nix/store/dld8a5q2bw5znfwha3x0xfw6b6mpvnw2-nvidia-x11-570.181-6.12.41/lib/libnvidia-glcore.so.570.181
+       libnvidia-glcore.so (libc6,x86-64) => /nix/store/dld8a5q2bw5znfwha3x0xfw6b6mpvnw2-nvidia-x11-570.181-6.12.41/lib/libnvidia-glcore.so
        libnvidia-fbc.so.1 (libc6,x86-64) => /nix/store/dld8a5q2bw5znfwha3x0xfw6b6mpvnw2-nvidia-x11-570.181-6.12.41/lib/libnvidia-fbc.so.1
+       libnvidia-fbc.so (libc6,x86-64) => /nix/store/dld8a5q2bw5znfwha3x0xfw6b6mpvnw2-nvidia-x11-570.181-6.12.41/lib/libnvidia-fbc.so
        libnvidia-encode.so.1 (libc6,x86-64) => /nix/store/dld8a5q2bw5znfwha3x0xfw6b6mpvnw2-nvidia-x11-570.181-6.12.41/lib/libnvidia-encode.so.1
+       libnvidia-encode.so (libc6,x86-64) => /nix/store/dld8a5q2bw5znfwha3x0xfw6b6mpvnw2-nvidia-x11-570.181-6.12.41/lib/libnvidia-encode.so
        libnvidia-eglcore.so.570.181 (libc6,x86-64) => /nix/store/dld8a5q2bw5znfwha3x0xfw6b6mpvnw2-nvidia-x11-570.181-6.12.41/lib/libnvidia-eglcore.so.570.181
+       libnvidia-eglcore.so (libc6,x86-64) => /nix/store/dld8a5q2bw5znfwha3x0xfw6b6mpvnw2-nvidia-x11-570.181-6.12.41/lib/libnvidia-eglcore.so
        libnvidia-egl-xlib.so.1 (libc6,x86-64) => /nix/store/dld8a5q2bw5znfwha3x0xfw6b6mpvnw2-nvidia-x11-570.181-6.12.41/lib/libnvidia-egl-xlib.so.1
+       libnvidia-egl-xlib.so (libc6,x86-64) => /nix/store/dld8a5q2bw5znfwha3x0xfw6b6mpvnw2-nvidia-x11-570.181-6.12.41/lib/libnvidia-egl-xlib.so
        libnvidia-egl-xcb.so.1 (libc6,x86-64) => /nix/store/dld8a5q2bw5znfwha3x0xfw6b6mpvnw2-nvidia-x11-570.181-6.12.41/lib/libnvidia-egl-xcb.so.1
+       libnvidia-egl-xcb.so (libc6,x86-64) => /nix/store/dld8a5q2bw5znfwha3x0xfw6b6mpvnw2-nvidia-x11-570.181-6.12.41/lib/libnvidia-egl-xcb.so
        libnvidia-egl-wayland.so.1 (libc6,x86-64) => /nix/store/dld8a5q2bw5znfwha3x0xfw6b6mpvnw2-nvidia-x11-570.181-6.12.41/lib/libnvidia-egl-wayland.so.1
        libnvidia-egl-gbm.so.1 (libc6,x86-64) => /nix/store/dld8a5q2bw5znfwha3x0xfw6b6mpvnw2-nvidia-x11-570.181-6.12.41/lib/libnvidia-egl-gbm.so.1
        libnvidia-cfg.so.1 (libc6,x86-64) => /nix/store/dld8a5q2bw5znfwha3x0xfw6b6mpvnw2-nvidia-x11-570.181-6.12.41/lib/libnvidia-cfg.so.1
+       libnvidia-cfg.so (libc6,x86-64) => /nix/store/dld8a5q2bw5znfwha3x0xfw6b6mpvnw2-nvidia-x11-570.181-6.12.41/lib/libnvidia-cfg.so
        libnvidia-api.so.1 (libc6,x86-64) => /nix/store/dld8a5q2bw5znfwha3x0xfw6b6mpvnw2-nvidia-x11-570.181-6.12.41/lib/libnvidia-api.so.1
+       libnvidia-api.so (libc6,x86-64) => /nix/store/dld8a5q2bw5znfwha3x0xfw6b6mpvnw2-nvidia-x11-570.181-6.12.41/lib/libnvidia-api.so
        libnvidia-allocator.so.1 (libc6,x86-64) => /nix/store/dld8a5q2bw5znfwha3x0xfw6b6mpvnw2-nvidia-x11-570.181-6.12.41/lib/libnvidia-allocator.so.1
+       libnvidia-allocator.so (libc6,x86-64) => /nix/store/dld8a5q2bw5znfwha3x0xfw6b6mpvnw2-nvidia-x11-570.181-6.12.41/lib/libnvidia-allocator.so
        libnvcuvid.so.1 (libc6,x86-64) => /nix/store/dld8a5q2bw5znfwha3x0xfw6b6mpvnw2-nvidia-x11-570.181-6.12.41/lib/libnvcuvid.so.1
+       libnvcuvid.so (libc6,x86-64) => /nix/store/dld8a5q2bw5znfwha3x0xfw6b6mpvnw2-nvidia-x11-570.181-6.12.41/lib/libnvcuvid.so
        libnss_hesiod.so.2 (libc6,x86-64) => /lib/x86_64-linux-gnu/libnss_hesiod.so.2
        libnss_hesiod.so.2 (libc6,x86-64) => /nix/store/lmn7lwydprqibdkghw7wgcn21yhllz13-glibc-2.40-66/lib/libnss_hesiod.so.2
        libnss_hesiod.so (libc6,x86-64) => /nix/store/lmn7lwydprqibdkghw7wgcn21yhllz13-glibc-2.40-66/lib/libnss_hesiod.so
@@ -105,6 +131,7 @@
        libgnutls.so.30 (libc6,x86-64) => /lib/x86_64-linux-gnu/libgnutls.so.30
        libgmp.so.10 (libc6,x86-64) => /lib/x86_64-linux-gnu/libgmp.so.10
        libglxserver_nvidia.so.570.181 (libc6,x86-64) => /nix/store/dld8a5q2bw5znfwha3x0xfw6b6mpvnw2-nvidia-x11-570.181-6.12.41/lib/libglxserver_nvidia.so.570.181
+       libglxserver_nvidia.so (libc6,x86-64) => /nix/store/dld8a5q2bw5znfwha3x0xfw6b6mpvnw2-nvidia-x11-570.181-6.12.41/lib/libglxserver_nvidia.so
        libgcrypt.so.20 (libc6,x86-64) => /lib/x86_64-linux-gnu/libgcrypt.so.20
        libgcc_s.so.1 (libc6,x86-64) => /lib/x86_64-linux-gnu/libgcc_s.so.1
        libformw.so.6 (libc6,x86-64) => /lib/x86_64-linux-gnu/libformw.so.6
@@ -118,7 +145,9 @@
        libdebconfclient.so.0 (libc6,x86-64) => /lib/x86_64-linux-gnu/libdebconfclient.so.0
        libdb-5.3.so (libc6,x86-64) => /lib/x86_64-linux-gnu/libdb-5.3.so
        libcudadebugger.so.1 (libc6,x86-64) => /nix/store/dld8a5q2bw5znfwha3x0xfw6b6mpvnw2-nvidia-x11-570.181-6.12.41/lib/libcudadebugger.so.1
+       libcudadebugger.so (libc6,x86-64) => /nix/store/dld8a5q2bw5znfwha3x0xfw6b6mpvnw2-nvidia-x11-570.181-6.12.41/lib/libcudadebugger.so
        libcuda.so.1 (libc6,x86-64) => /nix/store/dld8a5q2bw5znfwha3x0xfw6b6mpvnw2-nvidia-x11-570.181-6.12.41/lib/libcuda.so.1
+       libcuda.so (libc6,x86-64) => /nix/store/dld8a5q2bw5znfwha3x0xfw6b6mpvnw2-nvidia-x11-570.181-6.12.41/lib/libcuda.so
        libcrypto.so.3 (libc6,x86-64) => /lib/x86_64-linux-gnu/libcrypto.so.3
        libcrypt.so.1 (libc6,x86-64) => /lib/x86_64-linux-gnu/libcrypt.so.1
        libcom_err.so.2 (libc6,x86-64) => /lib/x86_64-linux-gnu/libcom_err.so.2
@@ -141,9 +170,13 @@
        libanl.so (libc6,x86-64) => /nix/store/lmn7lwydprqibdkghw7wgcn21yhllz13-glibc-2.40-66/lib/libanl.so
        libacl.so.1 (libc6,x86-64) => /lib/x86_64-linux-gnu/libacl.so.1
        libGLX_nvidia.so.0 (libc6,x86-64) => /nix/store/dld8a5q2bw5znfwha3x0xfw6b6mpvnw2-nvidia-x11-570.181-6.12.41/lib/libGLX_nvidia.so.0
+       libGLX_nvidia.so (libc6,x86-64) => /nix/store/dld8a5q2bw5znfwha3x0xfw6b6mpvnw2-nvidia-x11-570.181-6.12.41/lib/libGLX_nvidia.so
        libGLESv2_nvidia.so.2 (libc6,x86-64) => /nix/store/dld8a5q2bw5znfwha3x0xfw6b6mpvnw2-nvidia-x11-570.181-6.12.41/lib/libGLESv2_nvidia.so.2
+       libGLESv2_nvidia.so (libc6,x86-64) => /nix/store/dld8a5q2bw5znfwha3x0xfw6b6mpvnw2-nvidia-x11-570.181-6.12.41/lib/libGLESv2_nvidia.so
        libGLESv1_CM_nvidia.so.1 (libc6,x86-64) => /nix/store/dld8a5q2bw5znfwha3x0xfw6b6mpvnw2-nvidia-x11-570.181-6.12.41/lib/libGLESv1_CM_nvidia.so.1
+       libGLESv1_CM_nvidia.so (libc6,x86-64) => /nix/store/dld8a5q2bw5znfwha3x0xfw6b6mpvnw2-nvidia-x11-570.181-6.12.41/lib/libGLESv1_CM_nvidia.so
        libEGL_nvidia.so.0 (libc6,x86-64) => /nix/store/dld8a5q2bw5znfwha3x0xfw6b6mpvnw2-nvidia-x11-570.181-6.12.41/lib/libEGL_nvidia.so.0
+       libEGL_nvidia.so (libc6,x86-64) => /nix/store/dld8a5q2bw5znfwha3x0xfw6b6mpvnw2-nvidia-x11-570.181-6.12.41/lib/libEGL_nvidia.so
        libBrokenLocale.so.1 (libc6,x86-64) => /lib/x86_64-linux-gnu/libBrokenLocale.so.1
        libBrokenLocale.so.1 (libc6,x86-64) => /nix/store/lmn7lwydprqibdkghw7wgcn21yhllz13-glibc-2.40-66/lib/libBrokenLocale.so.1
        libBrokenLocale.so (libc6,x86-64) => /nix/store/lmn7lwydprqibdkghw7wgcn21yhllz13-glibc-2.40-66/lib/libBrokenLocale.so
```

Thus, we want to keep the hook, but we want the hook not to fail when it tries to create symlinks that already exist with a slightly different target (https://github.com/NixOS/nixpkgs/issues/412324#issuecomment-3172776919).

When nvidia-container-toolkit 1.18.0 is released I'll have a look at this; we might need to patch it either upstream or on our tree.
