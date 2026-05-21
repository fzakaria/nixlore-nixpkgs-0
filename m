From: "knightfemale" <knightfemale@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gtk4: fails to compile for 32-bit platforms (i686-linux)
Date: Thu, 21 May 2026 02:31:47 +0000
Message-ID: <522426.c4504258103@nixpkgs.nixlore.dev>
In-Reply-To: <522426@nixpkgs.nixlore.dev>
References: <522426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/522426#issuecomment-4504258103
X-GitHub-Login: knightfemale
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also encountered this problem during the build process.

```bash
gtk4-i686-linux> ../gsk/gpu/gskvulkanimage.c:1278:22: error: assignment to 'VkImage' {aka 'long long unsigned int'} from 'void *' makes integer from pointer without a cast [-Wint-conversion]
gtk4-i686-linux>  1278 |       self->vk_image = NULL;
gtk4-i686-linux>       |                      ^
gtk4-i686-linux> [557/2057] Compiling C object gsk/libgsk.a.p/gpu_gskvulkanframe.c.o
gtk4-i686-linux> [558/2057] Compiling C object gtk/libgtk.a.p/meson-generated_.._a11y_atspi_atspi-accessible.c.o
gtk4-i686-linux> [559/2057] Compiling C object gsk/libgsk.a.p/gpu_gskvulkandevice.c.o
gtk4-i686-linux> [560/2057] Compiling C object gtk/libgtk.a.p/meson-generated_.._a11y_atspi_atspi-action.c.o
gtk4-i686-linux> [561/2057] Compiling C object gsk/libgsk.a.p/gpu_gskvulkanmemory.c.o
gtk4-i686-linux> [562/2057] Compiling C object gsk/libgsk.a.p/gpu_gskvulkanycbcr.c.o
gtk4-i686-linux> [563/2057] Compiling C object gsk/libgsk.a.p/gpu_gskgpunodeprocessor.c.o
gtk4-i686-linux> ninja: build stopped: subcommand failed.
error: Cannot build '/nix/store/zx2530407f5dzybb6bgyc463y0zj721d-gtk4-4.22.4.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/6c11c6knqzglkig3lifnxsf8ax62yjba-gtk4-4.22.4
         /nix/store/d8nahdn0pq7acdmyzvgph12vbpzvz1qw-gtk4-4.22.4-dev
         /nix/store/im4lxclkn1v5skcm5scs44irj9q1kx9h-gtk4-4.22.4-debug
         /nix/store/xw1wcxr1bmmsdjqrdlcsvc0dwakgvgsl-gtk4-4.22.4-devdoc
       Last 25 log lines:
       > [546/2057] Compiling C object gsk/libgsk.a.p/gpu_gskgpuprint.c.o
       > [547/2057] Compiling C object gsk/libgsk.a.p/gpu_gskgpurenderer.c.o
       > [548/2057] Compiling C object gsk/libgsk.a.p/gpu_gskgpuscissorop.c.o
       > [549/2057] Compiling C object gsk/libgsk.a.p/gpu_gskgpurenderpassop.c.o
       > [550/2057] Compiling C object gsk/libgsk.a.p/gpu_gskgpushaderop.c.o
       > [551/2057] Compiling C object gsk/libgsk.a.p/gpu_gskgpuutils.c.o
       > [552/2057] Compiling C object gsk/libgsk.a.p/gpu_gskgpuuploadop.c.o
       > [553/2057] Compiling C object gsk/libgsk.a.p/gpu_gskvulkanbuffer.c.o
       > [554/2057] Compiling C object gtk/libgtk.a.p/meson-generated_.._text-input-unstable-v3-protocol.c.o
       > [555/2057] Compiling C object gsk/libgsk.a.p/gpu_gskvulkandebugframe.c.o
       > [556/2057] Compiling C object gsk/libgsk.a.p/gpu_gskvulkanimage.c.o
       > FAILED: [code=1] gsk/libgsk.a.p/gpu_gskvulkanimage.c.o
       > gcc -Igsk/libgsk.a.p -Igsk -I../gsk -I. -I.. -Igsk/gpu -I../gsk/gpu -Igdk/x11 -I../gdk/x11 -Igdk -I../gdk -Igsk/gpu/shaders -Igdk/version -Igtk/css -I/nix/store/fiiyg5xkv6rqwmrbz1lw4634kvbbphfy-glib-2.88.1-dev/include -I/nix/store/fiiyg5xkv6rqwmrbz1lw4634kvbbphfy-glib-2.88.1-dev/include/glib-2.0 -I/nix/store/h8w127ms62k84b7gqp370y8f41942ryf-glib-2.88.1/lib/glib-2.0/include -I/nix/store/npbzh4gj0kawmlnsc393xc5rv5agaqmp-graphene-1.10.8-dev/include/graphene-1.0 -I/nix/store/qk187vvmnrwmyhv9pa4xdrqkkq5vvcf2-graphene-1.10.8/lib/graphene-1.0/include -I/nix/store/93mmbbxvis1vk7ih62lrdz3bi8sl45k6-harfbuzz-13.2.1-dev/include/harfbuzz -I/nix/store/aw95pwykc5abcnk1a22i6hjd50z50vjs-pango-1.57.1-dev/include/pango-1.0 -I/nix/store/yf4ivn4498xblh3qgk9sb12gng58f59y-cairo-1.18.4-dev/include/cairo -I/nix/store/gzysc4wxzlcgi104bvqivm1n1428p994-freetype-2.14.2-dev/include/freetype2 -I/nix/store/gzysc4wxzlcgi104bvqivm1n1428p994-freetype-2.14.2-dev/include -I/nix/store/szkx93107b3i912dahac1phrpk88s41f-gdk-pixbuf-2.44.6-dev/include/gdk-pixbuf-2.0 -I/nix/store/kali1qjjgr0ysbra7ndv2vy2ibl8xdzm-fribidi-1.0.16-dev/include/fribidi -I/nix/store/fh890mswvqj8qaqvzg6q7x25aclx9vwb-libepoxy-1.5.10-dev/include -I/nix/store/kndkzai26q3zvyawg970yd5iymjmp4j1-fontconfig-2.17.1-dev/include -I/nix/store/fiiyg5xkv6rqwmrbz1lw4634kvbbphfy-glib-2.88.1-dev/include/gio-unix-2.0 -I/nix/store/ivmr9icnx3ryrq8gydh2gpfb8s63fq17-vulkan-headers-1.4.341.0/include -I/nix/store/9cqhyxly0mcxp3k9yx86fm4akyb8bqd6-libdrm-2.4.133-dev/include -I/nix/store/9cqhyxly0mcxp3k9yx86fm4akyb8bqd6-libdrm-2.4.133-dev/include/libdrm -I/nix/store/5358z11z0my2134l5nqg3a9ma7bm1mig-libpng-apng-1.6.56-dev/include/libpng16 -I/nix/store/cb57lri45y4wjzdi6ikz8lxiiddzy0hj-libtiff-4.7.1-dev/include -I/nix/store/x0dl228354mcwzz7x6nqaxdxbcf9dg0x-libjpeg-turbo-3.1.4-dev/include -I/nix/store/vd173g4myq5r3zrx99lcdd3npvgn796b-libxkbcommon-1.13.1-dev/include -I/nix/store/fw901d9dm1j4arawyx2xc7kblwvspxfs-wayland-1.25.0-dev/include -I/nix/store/9m5xl3p3hffpvv6g66cqc99kfb0lai26-libx11-1.8.13-dev/include -I/nix/store/han1fsp7gahrnnkjh8hmg5yf6pvjl41l-xorgproto-2025.1/include -I/nix/store/mz3gnglmn613hnfz4gg9m6gapsl3azpy-libxrender-0.9.12-dev/include -I/nix/store/z6d3bnyn8yv7z606467pv1zrcrh7sqz7-libxi-1.8.2-dev/include -I/nix/store/2jgms2j0mwga8mqjvfsglm3p249lqsp8-libxext-1.3.7-dev/include -I/nix/store/wz6v57nz633zv5w95v2k50p09kil36ad-libxcursor-1.2.3-dev/include -I/nix/store/zp4yphqa052v2j1pq4r40pb1bjwgz23z-libxdamage-1.1.7-dev/include -I/nix/store/0m41y3wyffaq7jwwkhw5x1rylwv6xqwp-libxfixes-6.0.2-dev/include -I/nix/store/v0vjncf4plgcfnvn6lhx5v358rayq48q-libxrandr-1.5.5-dev/include -I/nix/store/a5r07949nb7i2flp8bkf36405wm066az-libxinerama-1.1.6-dev/include -fdiagnostics-color=always -D_FILE_OFFSET_BITS=64 -Wall -Winvalid-pch -std=gnu11 -DG_LOG_USE_STRUCTURED=1 -DGLIB_VERSION_MIN_REQUIRED=GLIB_VERSION_2_84 -DGLIB_VERSION_MAX_ALLOWED=GLIB_VERSION_2_84 '-DPANGO_VERSION_MIN_REQUIRED=G_ENCODE_VERSION(1,56)' '-DPANGO_VERSION_MAX_ALLOWED=G_ENCODE_VERSION(1,56)' '-DGTK_VERSION="4.22.4"' -D_GNU_SOURCE -fPIC -DGTK_COMPILATION '-DG_LOG_DOMAIN="Gsk"' -DG_LOG_STRUCTURED=1 -fno-strict-aliasing -Wno-missing-include-dirs -Wduplicated-branches -Wduplicated-cond -Wformat=2 -Wformat-nonliteral -Wformat-security -Wignored-qualifiers -Wimplicit-function-declaration -Wlogical-op -Wmisleading-indentation -Wmissing-format-attribute -Wmissing-include-dirs -Wmissing-noreturn -Wnested-externs -Wold-style-definition -Wpointer-arith -Wshadow -Wstrict-prototypes -Wswitch-default -Wswitch-enum -Wundef -Wuninitialized -Wunused -Waddress -Warray-bounds -Wempty-body -Wenum-int-mismatch -Wimplicit -Wimplicit-fallthrough -Wimplicit-fallthrough=5 -Winit-self -Wint-to-pointer-cast -Wmain -Wmissing-braces -Wmissing-declarations -Wmissing-prototypes -Wnonnull -Woverride-init -Wpointer-to-int-cast -Wredundant-decls -Wreturn-type -Wsequence-point -Wtrigraphs -Wvla -Wwrite-strings -Wcast-align -Wnull-dereference -fvisibility=hidden -MD -MQ gsk/libgsk.a.p/gpu_gskvulkanimage.c.o -MF gsk/libgsk.a.p/gpu_gskvulkanimage.c.o.d -o gsk/libgsk.a.p/gpu_gskvulkanimage.c.o -c ../gsk/gpu/gskvulkanimage.c
       > ../gsk/gpu/gskvulkanimage.c: In function 'gsk_vulkan_image_new_for_dmabuf':
       > ../gsk/gpu/gskvulkanimage.c:1278:22: error: assignment to 'VkImage' {aka 'long long unsigned int'} from 'void *' makes integer from pointer without a cast [-Wint-conversion]
       >  1278 |       self->vk_image = NULL;
       >       |                      ^
       > [557/2057] Compiling C object gsk/libgsk.a.p/gpu_gskvulkanframe.c.o
       > [558/2057] Compiling C object gtk/libgtk.a.p/meson-generated_.._a11y_atspi_atspi-accessible.c.o
       > [559/2057] Compiling C object gsk/libgsk.a.p/gpu_gskvulkandevice.c.o
       > [560/2057] Compiling C object gtk/libgtk.a.p/meson-generated_.._a11y_atspi_atspi-action.c.o
       > [561/2057] Compiling C object gsk/libgsk.a.p/gpu_gskvulkanmemory.c.o
       > [562/2057] Compiling C object gsk/libgsk.a.p/gpu_gskvulkanycbcr.c.o
       > [563/2057] Compiling C object gsk/libgsk.a.p/gpu_gskgpunodeprocessor.c.o
       > ninja: build stopped: subcommand failed.
       For full logs, run:
         nix log /nix/store/zx2530407f5dzybb6bgyc463y0zj721d-gtk4-4.22.4.drv
issue> building '/nix/store/82qqsq3bk3prha96f2wwy6axmv7w5xbc-issue.drv'
error: Cannot build '/nix/store/ayn2pxzhkv3igzn5l4403j0yhw4z5qn6-libadwaita-1.9.0.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/09sa8s52jlyhji72ms6q2w62miy865sh-libadwaita-1.9.0-debug
         /nix/store/919li00sznpgf8v9547p2zb84gcxn3pb-libadwaita-1.9.0-devdoc
         /nix/store/laywd8gvfj7l963qm32q0hp55qbsrwjd-libadwaita-1.9.0
         /nix/store/yrfd9ggz4ahd2s3gnxl1484rcwbzdfpq-libadwaita-1.9.0-dev
error: Cannot build '/nix/store/hv0bblqdjflq93bs3lp2bdykxxvnic3c-wrap-gapps-hook.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/vp47h96mw16w9miqsdks0gjz9vn6vr28-wrap-gapps-hook
error: Cannot build '/nix/store/0fh6spiky7g0yzl7l5jr79n5j0m2ldfm-zenity-4.2.2.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/j9gx0djwazdz02pq8ihqllkj63rkfpdk-zenity-4.2.2
error: Build failed due to failed dependency
error: Cannot build '/nix/store/zr9g0r07cp79nf9fynagx1qkizasx1nc-sdl3-3.4.8.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/0wcahv2zw6j390wzrq8qv2akpfvyqb5g-sdl3-3.4.8-installedTests
         /nix/store/3ivd83h0a0g6q2jjlv1lx405w7hr9ydd-sdl3-3.4.8-dev
         /nix/store/pmp027dbl1mr11bwvi6kkdmsvh35gv8h-sdl3-3.4.8
         /nix/store/xy9bw5xs5400hxqghz8g4icqwvas4fkd-sdl3-3.4.8-lib
error: Cannot build '/nix/store/h25fhygyabypkv1vipys8qidvmc1i5ma-sdl2-compat-2.32.68.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/a65izv9wr7is66j5q3rli58p97xdwk2q-sdl2-compat-2.32.68
         /nix/store/hnndax9kvxz3iy6mmi1wpg0lwlhmdj7v-sdl2-compat-2.32.68-dev
error: Cannot build '/nix/store/8kljpxdq5y4kycxg0yv4jnbsm0kc83yg-SDL_compat-1.2.76.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/skcazdkf51shprzqmarywydaf2gxg7c5-SDL_compat-1.2.76
error: Cannot build '/nix/store/10yz8qphk6wl7jzhzh5qx9yfdqc7x5g2-lutris-0.5.22-fhsenv-rootfs.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/sg4ikw2xwbi8q422yf42sxwpnnzkz7mh-lutris-0.5.22-fhsenv-rootfs
error: Cannot build '/nix/store/9gmydwj005ga45vifzgj00736i1nfkqr-lutris-0.5.22-bwrap.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/ia3z0440gsdz3vr5bsh0nb4mb8d2fh7x-lutris-0.5.22-bwrap
error: Cannot build '/nix/store/9qwsa6kb1dapvmh4byv9ywk1caxv7rz4-lutris-0.5.22.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/rm32j1ajlavam28lph2444y8hvfj4rs4-lutris-0.5.22
error: Cannot build '/nix/store/08zzw7281g15in3w3m2pz8siqz9x133l-home-manager-path.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/4jj43na8zrnnrrc45jppkkw9xkzbixrn-home-manager-path
error: Cannot build '/nix/store/kcnlp2p4mlfgn49h4srzb5z1z2wr7wcb-lutris-0.5.22-fish-completions.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/kc3y2jkc2d0c8y8qn1l6cr70w8r2r7g0-lutris-0.5.22-fish-completions
error: Cannot build '/nix/store/zarhpkgrgwd94rsi743gadqa6ipa0p4y-man-paths.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/d7b1ffgm6n276gjsps3n6dzdk6f39bb5-man-paths
error: Cannot build '/nix/store/m91xvc9f6gm13vqrapg1jwy5bl0fr6vg-admin-fish-completions.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/297r6jic1kq5yslk50xrrkwmxp0ax53k-admin-fish-completions
error: Cannot build '/nix/store/fiwf66ijkdfixvfsd6lbpabzkq92xi0d-hm_fontconfigconf.d10hmfonts.conf.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/3siy5d7g2pp2d9vdb24m2l8issm8xxyk-hm_fontconfigconf.d10hmfonts.conf
error: Cannot build '/nix/store/67399y24spw3af3vx74phglvczbmhd61-home-manager-generation.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/rfgraxqrkszgn2crsv9jkmnp0j3aqqwh-home-manager-generation
error: Cannot build '/nix/store/pncqv2fwkcw9gd6zi9ci9kbq4mw9bjax-man-cache.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/kmy9lpqspx0z5yinhh77qmk807hndc2c-man-cache
error: Cannot build '/nix/store/r0js1xnbwhnp28p8kgg9zr80zhd5y7d9-user-environment.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/qf60aqbk9wyd7wnz0ndksi9j9axcsfp3-user-environment
error: Cannot build '/nix/store/4bc09amml8qp1xl5q28pnc4xyjfvy8hr-etc.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/1wfwcmkk8izwjn3c5jv0bp1kwqfh3ps5-etc
error: Cannot build '/nix/store/abacfpbssnrwy9g8vxq6m49yh5j9945i-etc.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/dnx5vj9lg44wa9hjbg2iw160widmjmkp-etc
error: Cannot build '/nix/store/gkd2bzjjf25860xx0pnb870dcsf4xbif-etc.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/fz87qzn8da5x72drypl833wszqhzg3hk-etc
error: Cannot build '/nix/store/zknjzdbnksclfks9riahpdsp0vrmf6zd-etc.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/25s8adrbs8msxg4fm5h0hh8xrm3vmm73-etc
error: Cannot build '/nix/store/m746wfbx55gfs2229bfilzvh0d5rzl70-unit-home-manager-admin.service.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/3cyiiq8sbn99kcjdzh17pjrvk2gwasd9-unit-home-manager-admin.service
nixos-help> building '/nix/store/rzfhcvrpxcyl91rv599lvl3019jbd8xx-nixos-help.drv'
error: Cannot build '/nix/store/24ys1ajkcz4jaas9w67s67hrihik0z37-activate.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/rfmgfnb2y6617rh02x2p40ay0xxack7w-activate
error: Cannot build '/nix/store/73g25nr6sxi2k8xyfcdk5dqsnnqq11gj-activate.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/3xbnafvijxldz3p9rkf5z5gmxg9r3bb3-activate
error: Cannot build '/nix/store/7mbiks2rkrvw4hkyiwcshk2pymkczaw6-activate.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/z9hqal81njdz3mih3ig3wfa8z7p45xc6-activate
error: Cannot build '/nix/store/nkjr5ca5nzh1wgjvfp279l2lnyhbpb1p-activate.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/q6ac9czdd64352r4kjzfv3vpb5hcmva2-activate
error: Cannot build '/nix/store/4abaaswvmi6siczyrpav0g7zm1c4vma1-nixos-system-fl8850ua-26.05.20260520.32b7695.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/y20cfv6yk775hv1l5yqvd0dq15m704fc-nixos-system-fl8850ua-26.05.20260520.32b7695
error: Cannot build '/nix/store/avfh6mjhp6jaqly58z85hsyljx6w00m8-nixos-system-fl8850ua-26.05.20260520.32b7695.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/0qa99zzp5rj473bz0jwin78sldkh2mqz-nixos-system-fl8850ua-26.05.20260520.32b7695
error: Cannot build '/nix/store/g4q52y7813i9k99k7ykwfc41fw5yr8cf-nixos-system-fl8850ua-26.05.20260520.32b7695.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/fqkjqqlfci97k1b6lmz6jjds2s5937cq-nixos-system-fl8850ua-26.05.20260520.32b7695
error: Cannot build '/nix/store/yn0jpqj382m18djcv8ql6z92vf4n6fh1-nixos-system-fl8850ua-26.05.20260520.32b7695.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/4byq2llr6md3l9p1q00p57chsy9z19n7-nixos-system-fl8850ua-26.05.20260520.32b7695
```

Can confirm this reproduces on nixpkgs master when building for i686-linux (triggered by alsa.support32Bit = true on x86_64-linux host).
The upstream GNOME fix d2fa538eba (https://gitlab.gnome.org/GNOME/gtk/-/commit/d2fa538eba97b66d2bd5ac7d27b98925e4420e2f) resolves it — verified by applying a local overlay:

```nix
  gtk4Overlay = final: prev: {
    gtk4 = prev.gtk4.overrideAttrs (old: {
      patches = (old.patches or [ ]) ++ [
        (prev.fetchpatch {
          url = "https://gitlab.gnome.org/GNOME/gtk/-/commit/d2fa538eba97b66d2bd5ac7d27b98925e4420e2f.patch";
          hash = "sha256-DJIL6M3XcsjBoMO77OxNi84d1DxAphAfot3N7Nq1QqQ=";
        })
      ];
    });
  };
```
Build succeeds after the patch.
