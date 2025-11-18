From: "vjackson725" <vjackson725@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linuxKernel.packages.linux_6_16.evdi: Build failure
Date: Tue, 18 Nov 2025 04:47:26 +0000
Message-ID: <444397.c3545016543@nixpkgs.nixlore.dev>
In-Reply-To: <444397@nixpkgs.nixlore.dev>
References: <444397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/444397#issuecomment-3545016543
X-GitHub-Login: vjackson725
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am also experiencing this issue. Browsing the compiler log, I can find two compilation issues going on:
```
evdi_fb.c: In function 'evdi_framebuffer_init':
evdi_fb.c:347:57: error: passing argument 3 of 'drm_helper_mode_fill_fb_struct' from incompatible pointer type [-Wincompatible-pointer-types]
  347 |         drm_helper_mode_fill_fb_struct(dev, &efb->base, mode_cmd);
      |                                                         ^~~~~~~~
      |                                                         |
      |                                                         const struct drm_mode_fb_cmd2 *
In file included from /nix/store/4bf9vms03367wbv4pnr42c0lx4p65fvr-linux-6.17.7-dev/lib/modules/6.17.7/source/include/drm/drm_atomic_helper.h:33,
                 from /nix/store/4bf9vms03367wbv4pnr42c0lx4p65fvr-linux-6.17.7-dev/lib/modules/6.17.7/source/include/drm/drm_damage_helper.h:35,
                 from evdi_fb.c:29:
/nix/store/4bf9vms03367wbv4pnr42c0lx4p65fvr-linux-6.17.7-dev/lib/modules/6.17.7/source/include/drm/drm_modeset_helper.h:37:67: note: expected 'const struct drm_format_info *' but argument is of type 'const struct drm_mode_fb_cmd2 *'
   37 |                                     const struct drm_format_info *info,
      |                                     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~
evdi_fb.c:347:9: error: too few arguments to function 'drm_helper_mode_fill_fb_struct'
  347 |         drm_helper_mode_fill_fb_struct(dev, &efb->base, mode_cmd);
      |         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

```
and
```
evdi_modeset.c: At top level:
evdi_modeset.c:506:22: error: initialization of 'struct drm_framebuffer * (*)(struct drm_device *, struct drm_file *, const struct drm_format_info *, const struct drm_mode_fb_cmd2 *)' from incompatible pointer type 'struct drm_framebuffer * (*)(struct drm_device *, struct drm_file *, const struct drm_mode_fb_cmd2 *)' [-Wincompatible-pointer-types]
  506 |         .fb_create = evdi_fb_user_fb_create,
      |                      ^~~~~~~~~~~~~~~~~~~~~~
evdi_modeset.c:506:22: note: (near initialization for 'evdi_mode_funcs.fb_create')
In file included from /nix/store/4bf9vms03367wbv4pnr42c0lx4p65fvr-linux-6.17.7-dev/lib/modules/6.17.7/source/include/linux/mm.h:31,
                 from /nix/store/4bf9vms03367wbv4pnr42c0lx4p65fvr-linux-6.17.7-dev/lib/modules/6.17.7/source/include/linux/kallsyms.h:13,
                 from /nix/store/4bf9vms03367wbv4pnr42c0lx4p65fvr-linux-6.17.7-dev/lib/modules/6.17.7/source/include/linux/ftrace.h:13,
                 from /nix/store/4bf9vms03367wbv4pnr42c0lx4p65fvr-linux-6.17.7-dev/lib/modules/6.17.7/source/include/linux/kprobes.h:28,
                 from /nix/store/4bf9vms03367wbv4pnr42c0lx4p65fvr-linux-6.17.7-dev/lib/modules/6.17.7/source/include/linux/kgdb.h:19,
                 from /nix/store/4bf9vms03367wbv4pnr42c0lx4p65fvr-linux-6.17.7-dev/lib/modules/6.17.7/source/include/drm/drm_util.h:36,
                 from /nix/store/4bf9vms03367wbv4pnr42c0lx4p65fvr-linux-6.17.7-dev/lib/modules/6.17.7/source/include/drm/drm_connector.h:32,
                 from /nix/store/4bf9vms03367wbv4pnr42c0lx4p65fvr-linux-6.17.7-dev/lib/modules/6.17.7/source/include/drm/drm_modes.h:33:
```
but there's also a lot of spam due to mixing signed and unsigned ints, so I may have missed some. It might be good to disable that particular lint, if the code that DisplayLink provides is going to rely on implicit casting so heavily.
