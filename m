From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ludusavi: cleanup system dependencies
Date: Fri, 06 Nov 2026 19:49:07 +0000
Message-ID: <584124.r5806065324@nixpkgs.nixlore.dev>
In-Reply-To: <584124@nixpkgs.nixlore.dev>
References: <584124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584124#pullrequestreview-5806065324
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

- [x] builds
- [x] runs post-build
- [x] ldd shows the new deps
```
❯ ldd result/bin/.ludusavi-wrapped
        linux-vdso.so.1 (0x00007069630df000)
        libgtk-3.so.0 => /nix/store/lymi4f7x5f54mwc8hhj5cpg0n8z82jaz-gtk+3-3.24.52/lib/libgtk-3.so.0 (0x0000706960000000)
        libgobject-2.0.so.0 => /nix/store/rj0sh9bqfc62j2jvh6zahd0a9rpnwgw9-glib-2.90.0/lib/libgobject-2.0.so.0 (0x000070696306c000)
        libglib-2.0.so.0 => /nix/store/rj0sh9bqfc62j2jvh6zahd0a9rpnwgw9-glib-2.90.0/lib/libglib-2.0.so.0 (0x000070695fe92000)
        libsqlite3.so => /nix/store/da0jhl7dj82flrp9wld11jp3pvs9raxa-sqlite-3.54.0/lib/libsqlite3.so (0x000070695fcdc000)
        libzstd.so.1 => /nix/store/2a69456iqj6rzzc2ys7l2yypsv1w6l5m-zstd-1.5.7/lib/libzstd.so.1 (0x000070695fc05000)
        libbz2.so.1 => /nix/store/930sd5x7lp8xnwvzk2fpzg5ffwbjgbcz-bzip2-1.0.8/lib/libbz2.so.1 (0x0000706963057000)
        libgcc_s.so.1 => /nix/store/myhwfdgqm39yms5clinafii9i1nmq43h-gcc-16.2.0-lib/lib/libgcc_s.so.1 (0x0000706963027000)
        libm.so.6 => /nix/store/r3hvhzl5fxhrgn0rfy5g7rda17702pj4-glibc-2.44-57/lib/libm.so.6 (0x000070695fae4000)
        libc.so.6 => /nix/store/r3hvhzl5fxhrgn0rfy5g7rda17702pj4-glibc-2.44-57/lib/libc.so.6 (0x000070695f800000)
        /nix/store/r3hvhzl5fxhrgn0rfy5g7rda17702pj4-glibc-2.44-57/lib/ld-linux-x86-64.so.2 => /nix/store/pqyiidz5mi73wv5f91d48s9plcqyj5bz-glibc-2.44-57/lib64/ld-linux-x86-64.so.2 (0x00007069630e1000)
        libgdk-3.so.0 => /nix/store/lymi4f7x5f54mwc8hhj5cpg0n8z82jaz-gtk+3-3.24.52/lib/libgdk-3.so.0 (0x000070695f6e2000)
        libgmodule-2.0.so.0 => /nix/store/rj0sh9bqfc62j2jvh6zahd0a9rpnwgw9-glib-2.90.0/lib/libgmodule-2.0.so.0 (0x000070696301e000)
        libgio-2.0.so.0 => /nix/store/rj0sh9bqfc62j2jvh6zahd0a9rpnwgw9-glib-2.90.0/lib/libgio-2.0.so.0 (0x000070695f400000)
        libpangocairo-1.0.so.0 => /nix/store/qz6h0r7f1jwa8dv10jz6n7wjwk9s4v9k-pango-1.58.2/lib/libpangocairo-1.0.so.0 (0x000070696300a000)
        libpango-1.0.so.0 => /nix/store/qz6h0r7f1jwa8dv10jz6n7wjwk9s4v9k-pango-1.58.2/lib/libpango-1.0.so.0 (0x000070695fa6c000)
        libharfbuzz.so.0 => /nix/store/l4cxxsx2zpmwm275wck1pmcl4g98dsy2-harfbuzz-14.5.1/lib/libharfbuzz.so.0 (0x000070695f27c000)
        libcairo.so.2 => /nix/store/r020s04y8608q03ayybg2kssia1jc9z2-cairo-1.18.6/lib/libcairo.so.2 (0x000070695f11f000)
        libpangoft2-1.0.so.0 => /nix/store/qz6h0r7f1jwa8dv10jz6n7wjwk9s4v9k-pango-1.58.2/lib/libpangoft2-1.0.so.0 (0x00007069607e2000)
        libfontconfig.so.1 => /nix/store/rbppbs3qnv7as8wnz7mn5h4wx0wjq4yn-fontconfig-2.18.3-lib/lib/libfontconfig.so.1 (0x000070695f665000)
        libfribidi.so.0 => /nix/store/6v9lkf7a07n9v3yva5mw6nhjzbv0d9k0-fribidi-1.0.18/lib/libfribidi.so.0 (0x00007069607c1000)
        libcairo-gobject.so.2 => /nix/store/r020s04y8608q03ayybg2kssia1jc9z2-cairo-1.18.6/lib/libcairo-gobject.so.2 (0x0000706962ffb000)
        libgdk_pixbuf-2.0.so.0 => /nix/store/bgrrk1crwbmc7phgzkipmrzc9x257i88-gdk-pixbuf-2.44.8/lib/libgdk_pixbuf-2.0.so.0 (0x000070695fa3b000)
        libatk-1.0.so.0 => /nix/store/wjwvwflfn09jks2gq6w470cf4qn6cbx1-at-spi2-core-2.62.0/lib/libatk-1.0.so.0 (0x000070695f639000)
        libepoxy.so.0 => /nix/store/pihv1d5p078ydv3ga2q63a4rbsdsh0f2-libepoxy-1.5.10/lib/libepoxy.so.0 (0x000070695effc000)
        libXi.so.6 => /nix/store/cyhr3klhvaggc0bcqqb67b25ly33bgfg-libxi-1.8.4/lib/libXi.so.6 (0x00007069607ac000)
        libX11.so.6 => /nix/store/nz6yl26svfj0qap9qnpvd26yp2gxn3xl-libx11-1.8.14/lib/libX11.so.6 (0x000070695eea3000)
        libatk-bridge-2.0.so.0 => /nix/store/wjwvwflfn09jks2gq6w470cf4qn6cbx1-at-spi2-core-2.62.0/lib/libatk-bridge-2.0.so.0 (0x000070695ee62000)
        libtinysparql-3.0.so.0 => /nix/store/04b8i6dk9kfqca5ps4jcvp8vx9dx9kri-tinysparql-3.12.0/lib/libtinysparql-3.0.so.0 (0x000070695ed82000)
        libXfixes.so.3 => /nix/store/hhp85inw9g37xmgqny2ii4bdrfy06fwj-libxfixes-6.0.2/lib/libXfixes.so.3 (0x0000706962ff1000)
        libffi.so.8 => /nix/store/zy879gpqy4w1yyzf1q0cbfkpa9fvs7xf-libffi-3.8.0/lib/libffi.so.8 (0x000070695fa24000)
        libpcre2-8.so.0 => /nix/store/m9y00qgmfbzvlffgbx0hi5hc38dps46q-pcre2-10.49/lib/libpcre2-8.so.0 (0x000070695ecd0000)
        libz.so.1 => /nix/store/kp68n1q6r8lzpf5mxjmfasn3zq2pql4x-zlib-1.3.2/lib/libz.so.1 (0x000070695f61a000)
        libxkbcommon.so.0 => /nix/store/4irfnnwv8iq34pf2irccxz1ypxy3plg9-libxkbcommon-1.13.2/lib/libxkbcommon.so.0 (0x000070695ec6f000)
        libwayland-client.so.0 => /nix/store/md555jfqdvwxhzm93mv3yl1ki6a2yd3g-wayland-1.26.0/lib/libwayland-client.so.0 (0x000070695ec5a000)
        libwayland-cursor.so.0 => /nix/store/md555jfqdvwxhzm93mv3yl1ki6a2yd3g-wayland-1.26.0/lib/libwayland-cursor.so.0 (0x000070695fa1a000)
        libwayland-egl.so.1 => /nix/store/md555jfqdvwxhzm93mv3yl1ki6a2yd3g-wayland-1.26.0/lib/libwayland-egl.so.1 (0x00007069607a7000)
        libXext.so.6 => /nix/store/ig03w1najff9c7rfi3fm7fsnr1azkfs7-libxext-1.3.7/lib/libXext.so.6 (0x000070695ec45000)
        libXcursor.so.1 => /nix/store/r3j78xcnqf1jl46gj7jj3bdvijyk0nvv-libxcursor-1.2.3/lib/libXcursor.so.1 (0x000070695ec37000)
        libXdamage.so.1 => /nix/store/cmgd662xssc0pza0hv05kwznn5h88ag4-libxdamage-1.1.7/lib/libXdamage.so.1 (0x000070695ec32000)
        libXcomposite.so.1 => /nix/store/jc5j9axzwla63bnnzbnkkfi6p6bw61s1-libxcomposite-0.4.7/lib/libXcomposite.so.1 (0x000070695ec2d000)
        libXrandr.so.2 => /nix/store/s50a95k9yig5a9y1v014yg47kj0cy638-libxrandr-1.5.5/lib/libXrandr.so.2 (0x000070695ec20000)
        libXinerama.so.1 => /nix/store/5v5157x6b5s80yin21mzbrr7iqc566sp-libxinerama-1.1.6/lib/libXinerama.so.1 (0x000070695ec1b000)
        libmount.so.1 => /nix/store/459kh2fvd4n7ayy4jbmsafq64pm4yyhj-util-linux-minimal-2.42.4-lib/lib/libmount.so.1 (0x000070695eb94000)
        libselinux.so.1 => /nix/store/v8ik1izlcgga2r33gh1ws9wgxsvf84bl-libselinux-3.11/lib/libselinux.so.1 (0x000070695eb5a000)
        libthai.so.0 => /nix/store/6mf2l62agqfy1hkxifm2lvhj90506zw0-libthai-0.1.30/lib/libthai.so.0 (0x000070695eb4d000)
        libfreetype.so.6 => /nix/store/92ymwd3gpjn4gf4gs9rhddmy3wi4zsb4-freetype-2.14.3/lib/libfreetype.so.6 (0x000070695ea68000)
        libgraphite2.so.3 => /nix/store/2wldva4axp3j7q44fz9gz5p7dvi4l8v4-graphite2-1.3.15/lib/libgraphite2.so.3 (0x000070695ea3b000)
        libpng16.so.16 => /nix/store/d7pn11xv3qyfdfx33fgwvcqlnxhlnhpj-libpng-apng-1.6.59/lib/libpng16.so.16 (0x000070695e9fb000)
        libXrender.so.1 => /nix/store/rqq907s6kn0d7b2n737c5v6qqgbp5p8x-libxrender-0.9.13/lib/libXrender.so.1 (0x000070695e9ef000)
        libxcb.so.1 => /nix/store/hnprfn6a77gb9lk42h0ib1dhqd944rvp-libxcb-1.17.0/lib/libxcb.so.1 (0x000070695e9c3000)
        libxcb-render.so.0 => /nix/store/hnprfn6a77gb9lk42h0ib1dhqd944rvp-libxcb-1.17.0/lib/libxcb-render.so.0 (0x000070695e9b1000)
        libxcb-shm.so.0 => /nix/store/hnprfn6a77gb9lk42h0ib1dhqd944rvp-libxcb-1.17.0/lib/libxcb-shm.so.0 (0x000070695e9ac000)
        libpixman-1.so.0 => /nix/store/lc5vzk58j2xh96ckiklh7z820n3ym9y7-pixman-0.46.4/lib/libpixman-1.so.0 (0x000070695e8ef000)
        libexpat.so.1 => /nix/store/40ixrl4ppcv6xa7r17pqxrllb9wj3b6s-expat-2.9.0/lib/libexpat.so.1 (0x000070695e8bb000)
        libpthread.so.0 => /nix/store/r3hvhzl5fxhrgn0rfy5g7rda17702pj4-glibc-2.44-57/lib/libpthread.so.0 (0x000070695e8b6000)
        libjpeg.so.62 => /nix/store/254b1mxrkhfykqrrw4fhzf4ks9scgm1q-libjpeg-turbo-3.2.0/lib/libjpeg.so.62 (0x000070695e7dd000)
        libatspi.so.0 => /nix/store/wjwvwflfn09jks2gq6w470cf4qn6cbx1-at-spi2-core-2.62.0/lib/libatspi.so.0 (0x000070695e798000)
        libdbus-1.so.3 => /nix/store/qbv74lpzb7i6zkv1kd3wzm7i758vmn1v-dbus-1.16.2-lib/lib/libdbus-1.so.3 (0x000070695e73c000)
        libjson-glib-1.0.so.0 => /nix/store/gf6q6pclqdmig7iw8zifl4jzqnf8cmhx-json-glib-1.10.8/lib/libjson-glib-1.0.so.0 (0x000070695e70c000)
        libxml2.so.16 => /nix/store/wa7a9r7b6asfir8r8wdp7wbzx3dj8qhm-libxml2-2.15.4/lib/libxml2.so.16 (0x000070695e5b5000)
        libblkid.so.1 => /nix/store/459kh2fvd4n7ayy4jbmsafq64pm4yyhj-util-linux-minimal-2.42.4-lib/lib/libblkid.so.1 (0x000070695e54c000)
        libdl.so.2 => /nix/store/r3hvhzl5fxhrgn0rfy5g7rda17702pj4-glibc-2.44-57/lib/libdl.so.2 (0x000070695e547000)
        libdatrie.so.1 => /nix/store/qn4gmrk7sfjbq3648sf3xjb0f1rnp2sc-libdatrie-2019-12-20-lib/lib/libdatrie.so.1 (0x000070695e53b000)
        libbrotlidec.so.1 => /nix/store/sx0fyd6228r3m84d5bccs6d5kz81lh9n-brotli-1.2.1-lib/lib/libbrotlidec.so.1 (0x000070695e52b000)
        libXau.so.6 => /nix/store/1vf3gs73myaha9a90w4s29z0v0vprs5w-libxau-1.0.12/lib/libXau.so.6 (0x000070695e525000)
        libXdmcp.so.6 => /nix/store/zcc3ps8kx9vbfzr4c5qcm2hhyfifddkk-libxdmcp-1.1.5/lib/libXdmcp.so.6 (0x000070695e51d000)
        libsystemd.so.0 => /nix/store/xj7bg66n0xqgk79jy1z5vnjscinf680j-systemd-minimal-262/lib/libsystemd.so.0 (0x000070695e38c000)
        libbrotlicommon.so.1 => /nix/store/sx0fyd6228r3m84d5bccs6d5kz81lh9n-brotli-1.2.1-lib/lib/libbrotlicommon.so.1 (0x000070695e369000)
```
