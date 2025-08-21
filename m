From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fcitx5: fix svg loading
Date: Thu, 21 Aug 2025 23:50:39 +0000
Message-ID: <428697.rc2292370523@nixpkgs.nixlore.dev>
In-Reply-To: <428697.rc2252014451@nixpkgs.nixlore.dev>
References: <428697@nixpkgs.nixlore.dev> <428697.rc2252014451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428697#discussion_r2292370523
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/fcitx5/with-addons.nix b/pkgs/tools/inputmethods/fcitx5/with-addons.nix
> @@ -25,10 +26,15 @@ symlinkJoin {
> [...]
> +    librsvg
> +  ];
> +
>    nativeBuildInputs = [ makeBinaryWrapper ];
>  
>    postBuild = ''
>      wrapProgram $out/bin/fcitx5 \
> +      --set GDK_PIXBUF_MODULE_FILE "$GDK_PIXBUF_MODULE_FILE" \

It supports inputting with application of all gtk versions, but itself certainly does not use all gtk versions for drawing the UI, in fact I think it does not use gtk at all. But it does use gdk-pixbuf for loading image resources, necessitating the dependency on gdk-pixbuf modules. But again, this may or may not be the best fix, as if we are adding librsvg here, we are also opening up the flood gate for adding libraries for loading all possible image formats. 

```
$ lddtree result/lib/fcitx5/libclassicui.so
result/lib/fcitx5/libclassicui.so (interpreter => None)
    libFcitx5Core.so.7 => /nix/store/a0lyqd1ij9rcjqfbdyxpl526lfmmkiix-fcitx5-5.1.12/lib/libFcitx5Core.so.7
        libxkbcommon.so.0 => /nix/store/7nm8j8gf7g6sp6jp0kiiln3p1kklzslr-libxkbcommon-1.10.0/lib/libxkbcommon.so.0
        libuuid.so.1 => /nix/store/29f7lcljr566rb1cqf14a3rcjpajbg7i-util-linux-minimal-2.41-lib/lib/libuuid.so.1
            libpthread.so.0 => /nix/store/lmn7lwydprqibdkghw7wgcn21yhllz13-glibc-2.40-66/lib/libpthread.so.0
            ld-linux-x86-64.so.2 => /nix/store/lmn7lwydprqibdkghw7wgcn21yhllz13-glibc-2.40-66/lib/ld-linux-x86-64.so.2
    libwayland-client.so.0 => /nix/store/xxm9rhjdxpmp1kdjcq3j0gzc1b4s4y00-wayland-1.24.0/lib/libwayland-client.so.0
        libffi.so.8 => /nix/store/qfz8slc34jinyfkvmskaplijj8a79w25-libffi-3.5.1/lib/libffi.so.8
    libwayland-cursor.so.0 => /nix/store/xxm9rhjdxpmp1kdjcq3j0gzc1b4s4y00-wayland-1.24.0/lib/libwayland-cursor.so.0
    libxcb-util.so.1 => /nix/store/jn1p26g19x39rml59pi21qmks1c0si8p-xcb-util-0.4.1/lib/libxcb-util.so.1
    libxcb-icccm.so.4 => /nix/store/369n4grgdkxfcjiyc8d0rrckhv7n4l9k-xcb-util-wm-0.4.2/lib/libxcb-icccm.so.4
    libxcb-xinerama.so.0 => /nix/store/gk2g52fcbwlh0qvczci2clc5zxjnb28m-libxcb-1.17.0/lib/libxcb-xinerama.so.0
        libXau.so.6 => /nix/store/q18ggx06ds7shnb7rw0m2p2j2aznda24-libXau-1.0.12/lib/libXau.so.6
        libXdmcp.so.6 => /nix/store/24kf4iz4g7gkh6mccjr4g616nalf67bk-libXdmcp-1.1.5/lib/libXdmcp.so.6
    libxcb-randr.so.0 => /nix/store/gk2g52fcbwlh0qvczci2clc5zxjnb28m-libxcb-1.17.0/lib/libxcb-randr.so.0
    libxcb-ewmh.so.2 => /nix/store/369n4grgdkxfcjiyc8d0rrckhv7n4l9k-xcb-util-wm-0.4.2/lib/libxcb-ewmh.so.2
    libFcitx5Config.so.6 => /nix/store/a0lyqd1ij9rcjqfbdyxpl526lfmmkiix-fcitx5-5.1.12/lib/libFcitx5Config.so.6
    libpangocairo-1.0.so.0 => /nix/store/jmjzwbsx3i3ahid7in49429116rv2b2w-pango-1.56.3/lib/libpangocairo-1.0.so.0
        libpangoft2-1.0.so.0 => /nix/store/jmjzwbsx3i3ahid7in49429116rv2b2w-pango-1.56.3/lib/libpangoft2-1.0.so.0
            libfreetype.so.6 => /nix/store/vy0mz3qcqdycf9dxp7s06a1dizg7xwqi-freetype-2.13.3/lib/libfreetype.so.6
                libz.so.1 => /nix/store/97jdzvwjgwy2g4xcijimadl0vpj6laqh-zlib-1.3.1/lib/libz.so.1
                libbz2.so.1 => /nix/store/d30jzadpdsxdk7jwp7h3znrfr5gpf816-bzip2-1.0.8/lib/libbz2.so.1
                libpng16.so.16 => /nix/store/fvjkayjwp5ysfkmbvr4g5g4l8ba36wmy-libpng-apng-1.6.47/lib/libpng16.so.16
                libbrotlidec.so.1 => /nix/store/csa88p9sbvp9hidfq0dpl23sshalmx2c-brotli-1.1.0-lib/lib/libbrotlidec.so.1
                    libbrotlicommon.so.1 => /nix/store/csa88p9sbvp9hidfq0dpl23sshalmx2c-brotli-1.1.0-lib/lib/libbrotlicommon.so.1
        libharfbuzz.so.0 => /nix/store/w46nrr5gly3vvsv2vmn5nfclznqngvc0-harfbuzz-11.2.1/lib/libharfbuzz.so.0
            libgraphite2.so.3 => /nix/store/fz27xn16j1j3svm431vxbgxrl744s4q8-graphite2-1.3.14/lib/libgraphite2.so.3
        libfontconfig.so.1 => /nix/store/lgcmyi7kylyx7d2kf8bszfr5vwpfnvfh-fontconfig-2.16.2-lib/lib/libfontconfig.so.1
            libexpat.so.1 => /nix/store/p23www756j3bjy9l1bf5bkwmr2vvd6h1-expat-2.7.1/lib/libexpat.so.1
    libpango-1.0.so.0 => /nix/store/jmjzwbsx3i3ahid7in49429116rv2b2w-pango-1.56.3/lib/libpango-1.0.so.0
        libfribidi.so.0 => /nix/store/yjmpym3ksdbrkdcipjhm8gayhlv0jp4r-fribidi-1.0.16/lib/libfribidi.so.0
        libthai.so.0 => /nix/store/2dmar7pdi52ydrpfrxpz4zn2p33isqaa-libthai-0.1.29/lib/libthai.so.0
            libdatrie.so.1 => /nix/store/jwcnc1a3pv207fggv58qqyzn6npyaw1b-libdatrie-2019-12-20-lib/lib/libdatrie.so.1
    libgdk_pixbuf-2.0.so.0 => /nix/store/084l9gcppiyqwglglzvwbvxgk3k6cw1j-gdk-pixbuf-2.42.12/lib/libgdk_pixbuf-2.0.so.0
        libgmodule-2.0.so.0 => /nix/store/kww24b3s330m61gy3n7fdl6517vpayv6-glib-2.84.3/lib/libgmodule-2.0.so.0
        libjpeg.so.62 => /nix/store/qcy4z04nv25sbiw9l2kixvahh4xlcbcs-libjpeg-turbo-3.1.1/lib/libjpeg.so.62
    libgio-2.0.so.0 => /nix/store/kww24b3s330m61gy3n7fdl6517vpayv6-glib-2.84.3/lib/libgio-2.0.so.0
        libmount.so.1 => /nix/store/29f7lcljr566rb1cqf14a3rcjpajbg7i-util-linux-minimal-2.41-lib/lib/libmount.so.1
            libblkid.so.1 => /nix/store/29f7lcljr566rb1cqf14a3rcjpajbg7i-util-linux-minimal-2.41-lib/lib/libblkid.so.1
        libselinux.so.1 => /nix/store/34lr4lwh8wxk86zrbhw3c91cjcxfwd80-libselinux-3.8.1/lib/libselinux.so.1
            libpcre2-8.so.0 => /nix/store/7bgq9cg5ak81wf8ci849649z4qxkqlf7-pcre2-10.44/lib/libpcre2-8.so.0
            libdl.so.2 => /nix/store/lmn7lwydprqibdkghw7wgcn21yhllz13-glibc-2.40-66/lib/libdl.so.2
    libgobject-2.0.so.0 => /nix/store/kww24b3s330m61gy3n7fdl6517vpayv6-glib-2.84.3/lib/libgobject-2.0.so.0
    libglib-2.0.so.0 => /nix/store/kww24b3s330m61gy3n7fdl6517vpayv6-glib-2.84.3/lib/libglib-2.0.so.0
    libFcitx5Utils.so.2 => /nix/store/a0lyqd1ij9rcjqfbdyxpl526lfmmkiix-fcitx5-5.1.12/lib/libFcitx5Utils.so.2
        libsystemd.so.0 => /nix/store/wq3ivni0plh7g8xl3my8qr9llh4dy7q4-systemd-257.6/lib/libsystemd.so.0
            libcap.so.2 => /nix/store/331hdkbhb3hkf82nghzcpaddxc92cxla-libcap-2.76-lib/lib/libcap.so.2
    libcairo.so.2 => /nix/store/29qc4slnbpvgzgjq04bprj5qmjf1v63x-cairo-1.18.4/lib/libcairo.so.2
        libX11.so.6 => /nix/store/cc238fjs80avjnhfqi4l8gwflqa8lb10-libX11-1.8.12/lib/libX11.so.6
        libXext.so.6 => /nix/store/fhidyiaqww37gzc6fh0ph5qk3vpv8vv6-libXext-1.3.6/lib/libXext.so.6
        libXrender.so.1 => /nix/store/ib95pg7blpx74an2q1435mf3chzfqvz9-libXrender-0.9.12/lib/libXrender.so.1
        libxcb-render.so.0 => /nix/store/gk2g52fcbwlh0qvczci2clc5zxjnb28m-libxcb-1.17.0/lib/libxcb-render.so.0
        libxcb-shm.so.0 => /nix/store/gk2g52fcbwlh0qvczci2clc5zxjnb28m-libxcb-1.17.0/lib/libxcb-shm.so.0
        libpixman-1.so.0 => /nix/store/c2dv7ggdgyhqzb2qkqxfa1a7jgm5vi2y-pixman-0.46.2/lib/libpixman-1.so.0
    libxcb.so.1 => /nix/store/gk2g52fcbwlh0qvczci2clc5zxjnb28m-libxcb-1.17.0/lib/libxcb.so.1
    libstdc++.so.6 => /nix/store/fkw48vh7ivlvlmhp4j30hy2gvg00jgin-gcc-14.3.0-lib/lib/libstdc++.so.6
    libm.so.6 => /nix/store/lmn7lwydprqibdkghw7wgcn21yhllz13-glibc-2.40-66/lib/libm.so.6
    libgcc_s.so.1 => /nix/store/fkw48vh7ivlvlmhp4j30hy2gvg00jgin-gcc-14.3.0-lib/lib/libgcc_s.so.1
    libc.so.6 => /nix/store/lmn7lwydprqibdkghw7wgcn21yhllz13-glibc-2.40-66/lib/libc.so.6
```
