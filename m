From: "krizSolution" <krizSolution@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nvidia-drm
Date: Fri, 17 Oct 2025 18:56:39 +0000
Message-ID: <452057.c3416725105@nixpkgs.nixlore.dev>
In-Reply-To: <452057@nixpkgs.nixlore.dev>
References: <452057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/452057#issuecomment-3416725105
X-GitHub-Login: krizSolution
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i was able to do a rebuild with no nvidia but experimental features activated. but i was not able to build with nvidia turned back on afterwards:

> CC [M]  nvidia-drm/nv-pci-table.o
> nvidia-drm/nvidia-drm-drv.c:237:18: error: initialization of 'struct drm_framebuffer * (*)(struct drm_device *, struct drm_file *, const struct drm_format_info *, const struct drm_mode_fb_cmd2 *)' from incompatible pointer type 'struct drm_framebuffer * (*)(struct drm_device *, struct drm_file *, const struct drm_mode_fb_cmd2 *)' [-Wincompatible-pointer-types]
>   237 |     .fb_create = nv_drm_framebuffer_create,
>       |                  ^~~~~~~~~~~~~~~~~~~~~~~~~
> nvidia-drm/nvidia-drm-drv.c:237:18: note: (near initialization for 'nv_mode_config_funcs.fb_create')
>   CC [M]  nvidia-drm/nvidia-drm-gem-nvkms-memory.o
> make[4]: *** [/nix/store/zfaz3z7kj612yhwnmskkdvkjm2gqs12j-linux-6.17.1-dev/lib/modules/6.17.1/source/scripts/Makefile.build:287: nvidia-drm/nvidia-drm-drv.o] Error 1
> make[4]: *** Waiting for unfinished jobs....
> nvidia-drm/nvidia-drm-fb.c: In function 'nv_drm_internal_framebuffer_create':
> nvidia-drm/nvidia-drm-fb.c:276:9: error: passing argument 3 of 'drm_helper_mode_fill_fb_struct' from incompatible pointer type [-Wincompatible-pointer-types]
>   276 |         cmd);
>       |         ^~~
>       |         |
>       |         struct drm_mode_fb_cmd2 *
> In file included from /nix/store/zfaz3z7kj612yhwnmskkdvkjm2gqs12j-linux-6.17.1-dev/lib/modules/6.17.1/source/include/drm/drm_atomic_helper.h:33,
>                  from nvidia-drm/nvidia-drm-helper.h:191,
>                  from nvidia-drm/nvidia-drm-fb.c:32:
> /nix/store/zfaz3z7kj612yhwnmskkdvkjm2gqs12j-linux-6.17.1-dev/lib/modules/6.17.1/source/include/drm/drm_modeset_helper.h:37:67: note: expected 'const struct drm_format_info *' but argument is of type 'struct drm_mode_fb_cmd2 *'
>    37 |                                     const struct drm_format_info *info,
>       |                                     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~
> nvidia-drm/nvidia-drm-fb.c:271:5: error: too few arguments to function 'drm_helper_mode_fill_fb_struct'
>   271 |     drm_helper_mode_fill_fb_struct(
>       |     ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> /nix/store/zfaz3z7kj612yhwnmskkdvkjm2gqs12j-linux-6.17.1-dev/lib/modules/6.17.1/source/include/drm/drm_modeset_helper.h:35:6: note: declared here
>    35 | void drm_helper_mode_fill_fb_struct(struct drm_device *dev,
>       |      ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> make[4]: *** [/nix/store/zfaz3z7kj612yhwnmskkdvkjm2gqs12j-linux-6.17.1-dev/lib/modules/6.17.1/source/scripts/Makefile.build:287: nvidia-drm/nvidia-drm-fb.o] Error 1
> make[3]: *** [/nix/store/zfaz3z7kj612yhwnmskkdvkjm2gqs12j-linux-6.17.1-dev/lib/modules/6.17.1/source/Makefile:2011: .] Error 2
> make[2]: *** [/nix/store/zfaz3z7kj612yhwnmskkdvkjm2gqs12j-linux-6.17.1-dev/lib/modules/6.17.1/source/Makefile:248: __sub-make] Error 2
> make[2]: Leaving directory '/build/NVIDIA-Linux-x86_64-570.153.02/kernel'
> make[1]: *** [Makefile:248: __sub-make] Error 2
> make[1]: Leaving directory '/nix/store/zfaz3z7kj612yhwnmskkdvkjm2gqs12j-linux-6.17.1-dev/lib/modules/6.17.1/source'
> make: *** [Makefile:115: modules] Error 2
> error: builder for '/nix/store/vk7kmx09k21kj9h4si3c394g1bk4vj9p-nvidia-x11-570.153.02-6.17.1.drv' failed with exit code 2
> error: 1 dependencies of derivation '/nix/store/wf00ajvklzslff3xa02qsbjrm397l4bz-firmware.drv' failed to build
> error: 1 dependencies of derivation '/nix/store/1w7f5aabqcamvl8krzgccz63shsilwg4-graphics-drivers-32bit.drv' failed to build
> error: 1 dependencies of derivation '/nix/store/gq6n0y00q4nyswg0aikg9nnm6527rq2x-graphics-drivers.drv' failed to build
> error: 1 dependencies of derivation '/nix/store/vcc0kajdxrjhcqnpj1m83x42nyk1i96j-linux-6.17.1-modules.drv' failed to build
> error: 1 dependencies of derivation '/nix/store/52a3dmir2r7s4xvkh5k1azjsvn9zr0nm-nvidia-settings-570.153.02.drv' failed to build
> error: 1 dependencies of derivation '/nix/store/5vjc3q3vqv907zwrsrlggnfkjd20sy8w-steam-fhsenv-rootfs.drv' failed to build
> error: 1 dependencies of derivation '/nix/store/4h3xd7fghb4g3shglfpgackgqyrnc7sw-steam-run-fhsenv-rootfs.drv' failed to build
> error: 1 dependencies of derivation '/nix/store/7ii9hlibb9jzggwzkg148gkrga4fw2xz-xserver.conf.drv' failed to build
> error: 1 dependencies of derivation '/nix/store/0a68fdkajx48g2axq2rdq8k5bnm1q66x-etc-modprobe.d-firmware.conf.drv' failed to build
> error: 2 dependencies of derivation '/nix/store/40p91rk1dk3xbd4s276nhw3avw2xn2m3-graphics-driver.conf.drv' failed to build
> error: 2 dependencies of derivation '/nix/store/bg3brwgzf952cgfsz3j5mx7cv7f0hrdc-linux-6.17.1-modules-shrunk.drv' failed to build
> error: 1 dependencies of derivation '/nix/store/mjih7xiaqnqix69q0rf7mgw6q3kks8pb-steam-bwrap.drv' failed to build
> error: 1 dependencies of derivation '/nix/store/k626899pq3da92sy9sir1f98cvycs9h6-steam-run-bwrap.drv' failed to build
> error: 1 dependencies of derivation '/nix/store/rllhb101basvc8wkx36irinwccw6yr8q-xserver-wrapper.drv' failed to build
> error: 1 dependencies of derivation '/nix/store/07kja1fdsf3796hszyrw0fw30b6lfdm9-closure-info.drv' failed to build
> error: 1 dependencies of derivation '/nix/store/y5rql90dx2xyb1fn6lzx79rssqcp7j44-sddm.conf.drv' failed to build
> error: 1 dependencies of derivation '/nix/store/3hk42x9jx1waqgpwzwnrjxmbs3fs8gfk-steam-run.drv' failed to build
> error: 1 dependencies of derivation '/nix/store/crk98i9yvxka2c8lalmmci6nz1ilhvpi-steam.drv' failed to build
> error: 1 dependencies of derivation '/nix/store/csibwd6qdp53nj2a42bvy7x32xnklk53-tmpfiles.d.drv' failed to build
> error: 1 dependencies of derivation '/nix/store/cffmrrr8sfaciq47pz5zfrzlhm7a3xfb-X-Restart-Triggers-systemd-tmpfiles-resetup.drv' failed to build
> error: 2 dependencies of derivation '/nix/store/i1n4kxm8xz9g3af5y29vh0jnpjzf22zs-initrd-linux-6.17.1.drv' failed to build
> error: 4 dependencies of derivation '/nix/store/4dihpwqjczsf1m1za7zydaxml5x6kjq5-system-path.drv' failed to build
> error: 1 dependencies of derivation '/nix/store/fdcj8qjxypmkb6cwwvxnpz316khr2vmi-X-Restart-Triggers-polkit.drv' failed to build
> error: 1 dependencies of derivation '/nix/store/x5siadkkis98n2md5xfxkf5mn81lmp6p-boot.json.drv' failed to build
> error: 1 dependencies of derivation '/nix/store/lp9pkn84d5kw04nn8akmf22m64ik5yk8-dbus-1.drv' failed to build
> error: 1 dependencies of derivation '/nix/store/cy2wzkfas7m51c7nhy92zai39yvmhvqb-unit-accounts-daemon.service.drv' failed to build
> error: 1 dependencies of derivation '/nix/store/6q27lqy11dld37aqjl2qqaryzpfrw7df-unit-systemd-tmpfiles-resetup.service.drv' failed to build
> error: 1 dependencies of derivation '/nix/store/z7jr6gql1xdy5q18mvlfzj89jhyp10ni-X-Restart-Triggers-dbus.drv' failed to build
> error: 1 dependencies of derivation '/nix/store/10rimn177rqkikggl933vlyydpm935m5-unit-polkit.service.drv' failed to build
> error: 1 dependencies of derivation '/nix/store/k075vs87hvvy69f072lxqyc1w7z9w9gy-unit-dbus.service.drv' failed to build
> error: 1 dependencies of derivation '/nix/store/v96lja28f74hcfz9pv7xdrkxbj8fdbdf-unit-dbus.service.drv' failed to build
> error: 4 dependencies of derivation '/nix/store/nnbnzxx8d2g4zbn87wkwxadmdw56sdl1-system-units.drv' failed to build
> error: 1 dependencies of derivation '/nix/store/yl9zmxka81a03141n9zrhs993n6vs60s-user-units.drv' failed to build
> error: 8 dependencies of derivation '/nix/store/yjlir4dbs0ykv9p1mc7w2dkcawrfqnnl-etc.drv' failed to build
> error: 6 dependencies of derivation '/nix/store/1byav047wg9krsy4rggxmvlrc7x7nqia-nixos-system-pckriz-25.05.810995.5da4a26309e7.drv' failed to build

unfortunately when i now do a `nix derivation show` on one of the failed dependencies, i don't see any errors
