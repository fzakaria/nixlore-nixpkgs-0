From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moonshine: use system aws-lc and sqlite
Date: Thu, 29 Oct 2026 22:02:50 +0000
Message-ID: <580564.c6509353394@nixpkgs.nixlore.dev>
In-Reply-To: <580564@nixpkgs.nixlore.dev>
References: <580564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580564#issuecomment-6509353394
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> aws-lc is linked but not sqlite?

ldd shows it for me:
```
❯ ldd result/bin/*
        linux-vdso.so.1 (0x00007afcbd9f7000)
        libopus.so.0 => /nix/store/zllvn25rjq0xcbaxigy1w3qycd5nf4y6-libopus-1.6.1/lib/libopus.so.0 (0x00007afcbd978000)
        libevdev.so.2 => /nix/store/6vfgdp14f9w4biy319izarhj03a6k3rr-libevdev-1.13.6/lib/libevdev.so.2 (0x00007afcbc1e1000)
        libstdc++.so.6 => /nix/store/7a2cjhcgzyym5zaz6m4fksw47qvm150w-gcc-16.2.0-lib/lib/libstdc++.so.6 (0x00007afcbbe00000)
        libgbm.so.1 => /nix/store/b1l7xgbsd30sxxyg4ky013j2y4m4xrww-mesa-libgbm-26.1.3/lib/libgbm.so.1 (0x00007afcbd96f000)
        libwayland-client.so.0 => /nix/store/8vz293r6dqfci9p6m955yziz2agxx990-wayland-1.26.0/lib/libwayland-client.so.0 (0x00007afcbc1cc000)
        libm.so.6 => /nix/store/pqyiidz5mi73wv5f91d48s9plcqyj5bz-glibc-2.44-57/lib/libm.so.6 (0x00007afcbbcdf000)
        libxkbcommon.so.0 => /nix/store/mp9krn4yrm1hwh657y1aa2jv0x97fbin-libxkbcommon-1.13.2/lib/libxkbcommon.so.0 (0x00007afcbc16b000)
        libcrypto.so => /nix/store/9n8r19wpgq70vv1kwll66k2m0hvs02y4-aws-lc-5.12.0/lib/libcrypto.so (0x00007afcbb800000)
        libsqlite3.so => /nix/store/xrzzvmqkmx68f6yj1hy16gjvc1r2bmr8-sqlite-3.53.3/lib/libsqlite3.so (0x00007afcbb64f000)
        libgcc_s.so.1 => /nix/store/7a2cjhcgzyym5zaz6m4fksw47qvm150w-gcc-16.2.0-lib/lib/libgcc_s.so.1 (0x00007afcbc13d000)
        libc.so.6 => /nix/store/pqyiidz5mi73wv5f91d48s9plcqyj5bz-glibc-2.44-57/lib/libc.so.6 (0x00007afcbb400000)
        /nix/store/pqyiidz5mi73wv5f91d48s9plcqyj5bz-glibc-2.44-57/lib/ld-linux-x86-64.so.2 => /nix/store/pqyiidz5mi73wv5f91d48s9plcqyj5bz-glibc-2.44-57/lib64/ld-linux-x86-64.so.2 (0x00007afcbd9f9000)
        libdrm.so.2 => /nix/store/f5bymphw4ci3j34w3iw63v32pqpkxkjf-libdrm-2.4.134/lib/libdrm.so.2 (0x00007afcbc125000)
        libffi.so.8 => /nix/store/pfds9zw10xksh0zr7qplqg1lj9avs2gz-libffi-3.8.0/lib/libffi.so.8 (0x00007afcbc10e000)
        libz.so.1 => /nix/store/ji36842higmp6b06hbbpmzbd59g1c07c-zlib-1.3.2/lib/libz.so.1 (0x00007afcbc0ef000)
```
make sure you are running with staging-next or [equivalent vars set](https://gist.github.com/RossSmyth/380f59e361704e084fe84bf4ace90507)
