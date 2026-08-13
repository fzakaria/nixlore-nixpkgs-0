From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] airshipper: fix executable patchers and update dependencies
Date: Thu, 13 Aug 2026 23:06:57 +0000
Message-ID: <552298.c5287394726@nixpkgs.nixlore.dev>
In-Reply-To: <552298@nixpkgs.nixlore.dev>
References: <552298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552298#issuecomment-5287394726
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

patching seems good 

```shell
$ pwd
/home/pbsds/.local/share/airshipper

$ fd . -tx
profiles/default/veloren-server-cli
profiles/default/veloren-voxygen

$ fd . -tx -x ldd
        linux-vdso.so.1 (0x000070b07f726000)
        libstdc++.so.6 => /nix/store/r48746qznwqxxl9qzd8f08ny8mg1dg2y-gcc-15.3.0-lib/lib/libstdc++.so.6 (0x000070b077a00000)
        libudev.so.1 => /nix/store/m5wp1l4kqbacif4wcmif00c6kqzpqij5-systemd-minimal-libs-261.1/lib/libudev.so.1 (0x000070b07786a000)
        libasound.so.2 => /nix/store/y4iw2bnyk2l5xgx5ayhj8sp01928sh3x-alsa-lib-1.2.16.1/lib/libasound.so.2 (0x000070b077cd1000)
        libgcc_s.so.1 => /nix/store/r48746qznwqxxl9qzd8f08ny8mg1dg2y-gcc-15.3.0-lib/lib/libgcc_s.so.1 (0x000070b07f6ef000)
        libm.so.6 => /nix/store/avld9cdn23zab2ssl30h2r6444rqh6ms-glibc-2.42-67/lib/libm.so.6 (0x000070b077772000)
        libc.so.6 => /nix/store/avld9cdn23zab2ssl30h2r6444rqh6ms-glibc-2.42-67/lib/libc.so.6 (0x000070b077400000)
        /nix/store/0d8g8n0a11v6f5m2h416ajyxmnkwc3md-glibc-2.42-67/lib/ld-linux-x86-64.so.2 => /nix/store/avld9cdn23zab2ssl30h2r6444rqh6ms-glibc-2.42-67/lib64/ld-linux-x86-64.so.2 (0x000070b07f728000)
        libpthread.so.0 => /nix/store/0d8g8n0a11v6f5m2h416ajyxmnkwc3md-glibc-2.42-67/lib/libpthread.so.0 (0x000070b07f6ea000)
        librt.so.1 => /nix/store/0d8g8n0a11v6f5m2h416ajyxmnkwc3md-glibc-2.42-67/lib/librt.so.1 (0x000070b07f6e5000)
        linux-vdso.so.1 (0x0000779ad1779000)
        libgcc_s.so.1 => /nix/store/rdw0n35z6xhipyiq6sc8qv0mg7vrldaj-xgcc-15.2.0-libgcc/lib/libgcc_s.so.1 (0x0000779ad1744000)
        libm.so.6 => /nix/store/avld9cdn23zab2ssl30h2r6444rqh6ms-glibc-2.42-67/lib/libm.so.6 (0x0000779acc908000)
        libc.so.6 => /nix/store/avld9cdn23zab2ssl30h2r6444rqh6ms-glibc-2.42-67/lib/libc.so.6 (0x0000779acc600000)
        /nix/store/0d8g8n0a11v6f5m2h416ajyxmnkwc3md-glibc-2.42-67/lib/ld-linux-x86-64.so.2 => /nix/store/avld9cdn23zab2ssl30h2r6444rqh6ms-glibc-2.42-67/lib64/ld-linux-x86-64.so.2 (0x0000779ad177b000)
```
