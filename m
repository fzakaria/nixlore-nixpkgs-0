From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tectonic-unwrapped: fix build with system libs
Date: Sun, 08 Nov 2026 03:36:37 +0000
Message-ID: <584783.r5816455059@nixpkgs.nixlore.dev>
In-Reply-To: <584783@nixpkgs.nixlore.dev>
References: <584783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584783#pullrequestreview-5816455059
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] builds
- [x] ldd shows aws-lc
```
❯ ldd result/bin/*
result/bin/nextonic:
        linux-vdso.so.1 (0x00007b2dbc85b000)
        libstdc++.so.6 => /nix/store/myhwfdgqm39yms5clinafii9i1nmq43h-gcc-16.2.0-lib/lib/libstdc++.so.6 (0x00007b2dbb000000)
        libicuuc.so.78 => /nix/store/f6sc8iqwxy7ig3lqi07as1pz5mag109i-icu4c-78.3/lib/libicuuc.so.78 (0x00007b2dbac00000)
        libfontconfig.so.1 => /nix/store/rbppbs3qnv7as8wnz7mn5h4wx0wjq4yn-fontconfig-2.18.3-lib/lib/libfontconfig.so.1 (0x00007b2dbc7d4000)
        libfreetype.so.6 => /nix/store/92ymwd3gpjn4gf4gs9rhddmy3wi4zsb4-freetype-2.14.3/lib/libfreetype.so.6 (0x00007b2dbb31d000)
        libharfbuzz.so.0 => /nix/store/l4cxxsx2zpmwm275wck1pmcl4g98dsy2-harfbuzz-14.5.1/lib/libharfbuzz.so.0 (0x00007b2dbae7c000)
        libgraphite2.so.3 => /nix/store/2wldva4axp3j7q44fz9gz5p7dvi4l8v4-graphite2-1.3.15/lib/libgraphite2.so.3 (0x00007b2dbc7a7000)
        libpng16.so.16 => /nix/store/d7pn11xv3qyfdfx33fgwvcqlnxhlnhpj-libpng-apng-1.6.59/lib/libpng16.so.16 (0x00007b2dbc767000)
        libcrypto-awslc.so.1 => /nix/store/57mlpv4xradz30hx6g0wplma1qznb816-aws-lc-5.12.0/lib/libcrypto-awslc.so.1 (0x00007b2dba600000)
        libz.so.1 => /nix/store/kp68n1q6r8lzpf5mxjmfasn3zq2pql4x-zlib-1.3.2/lib/libz.so.1 (0x00007b2dbc746000)
        libgcc_s.so.1 => /nix/store/myhwfdgqm39yms5clinafii9i1nmq43h-gcc-16.2.0-lib/lib/libgcc_s.so.1 (0x00007b2dbb2ef000)
        libm.so.6 => /nix/store/r3hvhzl5fxhrgn0rfy5g7rda17702pj4-glibc-2.44-57/lib/libm.so.6 (0x00007b2dbaadf000)
        libc.so.6 => /nix/store/r3hvhzl5fxhrgn0rfy5g7rda17702pj4-glibc-2.44-57/lib/libc.so.6 (0x00007b2dba200000)
        /nix/store/r3hvhzl5fxhrgn0rfy5g7rda17702pj4-glibc-2.44-57/lib/ld-linux-x86-64.so.2 => /nix/store/pqyiidz5mi73wv5f91d48s9plcqyj5bz-glibc-2.44-57/lib64/ld-linux-x86-64.so.2 (0x00007b2dbc85d000)
        libicudata.so.78 => /nix/store/f6sc8iqwxy7ig3lqi07as1pz5mag109i-icu4c-78.3/lib/libicudata.so.78 (0x00007b2db8200000)
        libpthread.so.0 => /nix/store/r3hvhzl5fxhrgn0rfy5g7rda17702pj4-glibc-2.44-57/lib/libpthread.so.0 (0x00007b2dbc73f000)
        libexpat.so.1 => /nix/store/40ixrl4ppcv6xa7r17pqxrllb9wj3b6s-expat-2.9.0/lib/libexpat.so.1 (0x00007b2dbb2bb000)
        libbz2.so.1 => /nix/store/930sd5x7lp8xnwvzk2fpzg5ffwbjgbcz-bzip2-1.0.8/lib/libbz2.so.1 (0x00007b2dbc72a000)
        libbrotlidec.so.1 => /nix/store/sx0fyd6228r3m84d5bccs6d5kz81lh9n-brotli-1.2.1-lib/lib/libbrotlidec.so.1 (0x00007b2dbae6c000)
        libglib-2.0.so.0 => /nix/store/rj0sh9bqfc62j2jvh6zahd0a9rpnwgw9-glib-2.90.0/lib/libglib-2.0.so.0 (0x00007b2dba492000)
        libbrotlicommon.so.1 => /nix/store/sx0fyd6228r3m84d5bccs6d5kz81lh9n-brotli-1.2.1-lib/lib/libbrotlicommon.so.1 (0x00007b2dbaabc000)
        libpcre2-8.so.0 => /nix/store/m9y00qgmfbzvlffgbx0hi5hc38dps46q-pcre2-10.49/lib/libpcre2-8.so.0 (0x00007b2db814e000)
result/bin/tectonic:
        linux-vdso.so.1 (0x000071149d56f000)
        libstdc++.so.6 => /nix/store/myhwfdgqm39yms5clinafii9i1nmq43h-gcc-16.2.0-lib/lib/libstdc++.so.6 (0x000071149be00000)
        libicuuc.so.78 => /nix/store/f6sc8iqwxy7ig3lqi07as1pz5mag109i-icu4c-78.3/lib/libicuuc.so.78 (0x000071149ba00000)
        libfontconfig.so.1 => /nix/store/rbppbs3qnv7as8wnz7mn5h4wx0wjq4yn-fontconfig-2.18.3-lib/lib/libfontconfig.so.1 (0x000071149c183000)
        libfreetype.so.6 => /nix/store/92ymwd3gpjn4gf4gs9rhddmy3wi4zsb4-freetype-2.14.3/lib/libfreetype.so.6 (0x000071149bd1d000)
        libharfbuzz.so.0 => /nix/store/l4cxxsx2zpmwm275wck1pmcl4g98dsy2-harfbuzz-14.5.1/lib/libharfbuzz.so.0 (0x000071149b87c000)
        libgraphite2.so.3 => /nix/store/2wldva4axp3j7q44fz9gz5p7dvi4l8v4-graphite2-1.3.15/lib/libgraphite2.so.3 (0x000071149d538000)
        libpng16.so.16 => /nix/store/d7pn11xv3qyfdfx33fgwvcqlnxhlnhpj-libpng-apng-1.6.59/lib/libpng16.so.16 (0x000071149c143000)
        libcrypto-awslc.so.1 => /nix/store/57mlpv4xradz30hx6g0wplma1qznb816-aws-lc-5.12.0/lib/libcrypto-awslc.so.1 (0x000071149b400000)
        libz.so.1 => /nix/store/kp68n1q6r8lzpf5mxjmfasn3zq2pql4x-zlib-1.3.2/lib/libz.so.1 (0x000071149c124000)
        libgcc_s.so.1 => /nix/store/myhwfdgqm39yms5clinafii9i1nmq43h-gcc-16.2.0-lib/lib/libgcc_s.so.1 (0x000071149c0f6000)
        libm.so.6 => /nix/store/r3hvhzl5fxhrgn0rfy5g7rda17702pj4-glibc-2.44-57/lib/libm.so.6 (0x000071149b2df000)
        libc.so.6 => /nix/store/r3hvhzl5fxhrgn0rfy5g7rda17702pj4-glibc-2.44-57/lib/libc.so.6 (0x000071149b000000)
        /nix/store/r3hvhzl5fxhrgn0rfy5g7rda17702pj4-glibc-2.44-57/lib/ld-linux-x86-64.so.2 => /nix/store/pqyiidz5mi73wv5f91d48s9plcqyj5bz-glibc-2.44-57/lib64/ld-linux-x86-64.so.2 (0x000071149d571000)
        libicudata.so.78 => /nix/store/f6sc8iqwxy7ig3lqi07as1pz5mag109i-icu4c-78.3/lib/libicudata.so.78 (0x0000711499000000)
        libpthread.so.0 => /nix/store/r3hvhzl5fxhrgn0rfy5g7rda17702pj4-glibc-2.44-57/lib/libpthread.so.0 (0x000071149d52f000)
        libexpat.so.1 => /nix/store/40ixrl4ppcv6xa7r17pqxrllb9wj3b6s-expat-2.9.0/lib/libexpat.so.1 (0x000071149c0c2000)
        libbz2.so.1 => /nix/store/930sd5x7lp8xnwvzk2fpzg5ffwbjgbcz-bzip2-1.0.8/lib/libbz2.so.1 (0x000071149bd08000)
        libbrotlidec.so.1 => /nix/store/sx0fyd6228r3m84d5bccs6d5kz81lh9n-brotli-1.2.1-lib/lib/libbrotlidec.so.1 (0x000071149bcf8000)
        libglib-2.0.so.0 => /nix/store/rj0sh9bqfc62j2jvh6zahd0a9rpnwgw9-glib-2.90.0/lib/libglib-2.0.so.0 (0x0000711498e92000)
        libbrotlicommon.so.1 => /nix/store/sx0fyd6228r3m84d5bccs6d5kz81lh9n-brotli-1.2.1-lib/lib/libbrotlicommon.so.1 (0x000071149bcd5000)
        libpcre2-8.so.0 => /nix/store/m9y00qgmfbzvlffgbx0hi5hc38dps46q-pcre2-10.49/lib/libpcre2-8.so.0 (0x000071149b22d000)
```
- [x] runs post-build

Reviewed-by: RossSmyth <RossSmyth@users.noreply.github.com>
