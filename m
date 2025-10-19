From: "PassiveLemon" <PassiveLemon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nvidia-drm
Date: Sun, 19 Oct 2025 05:04:17 +0000
Message-ID: <452057.c3419218886@nixpkgs.nixlore.dev>
In-Reply-To: <452057@nixpkgs.nixlore.dev>
References: <452057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/452057#issuecomment-3419218886
X-GitHub-Login: PassiveLemon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

currently also getting a seemingly related issue on the latest nixpkgs-unstable branch (pulled like 10 minutes ago):
```
  CC [M]  nvidia-modeset/nv-kthread-q.o
  CC [M]  nvidia-drm/nvidia-drm.o
  CC [M]  nvidia-drm/nvidia-drm-drv.o
  CC [M]  nvidia-drm/nvidia-drm-utils.o
  CC [M]  nvidia-drm/nvidia-drm-crtc.o
  CC [M]  nvidia-drm/nvidia-drm-encoder.o
nvidia-drm/nvidia-drm-drv.c:182:18: error: initialization of 'struct drm_framebuffer * (*)(struct drm_device *, s>
  182 |     .fb_create = nv_drm_framebuffer_create,
      |                  ^~~~~~~~~~~~~~~~~~~~~~~~~
nvidia-drm/nvidia-drm-drv.c:182:18: note: (near initialization for 'nv_mode_config_funcs.fb_create')
make[4]: *** [/nix/store/prv5r3jljbq0iisnmgwdzk3fz0ac8wy1-linux-6.17.3-dev/lib/modules/6.17.3/source/scripts/Make>
make[4]: *** Waiting for unfinished jobs....
make[3]: *** [/nix/store/prv5r3jljbq0iisnmgwdzk3fz0ac8wy1-linux-6.17.3-dev/lib/modules/6.17.3/source/Makefile:201>
make[2]: *** [/nix/store/prv5r3jljbq0iisnmgwdzk3fz0ac8wy1-linux-6.17.3-dev/lib/modules/6.17.3/source/Makefile:248>
make[2]: Leaving directory '/build/NVIDIA-Linux-x86_64-580.65.06/kernel'
make[1]: *** [Makefile:248: __sub-make] Error 2
make[1]: Leaving directory '/nix/store/prv5r3jljbq0iisnmgwdzk3fz0ac8wy1-linux-6.17.3-dev/lib/modules/6.17.3/sourc>
make: *** [Makefile:138: modules] Error 2
```
