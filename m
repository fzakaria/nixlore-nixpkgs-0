From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] halloy: 2026.10 -> 2026.10.1
Date: Wed, 09 Dec 2026 11:38:32 +0000
Message-ID: <599786.r6259227769@nixpkgs.nixlore.dev>
In-Reply-To: <599786@nixpkgs.nixlore.dev>
References: <599786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599786#pullrequestreview-6259227769
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

read through the upstream commit logs, they all look reasonable enough. agreed that a backport should be acceptable, there's nothing that should break users majorly here. strftime format maybe a liiiiiitle bit, but i think that's okay.

built and tested on x86_64-linux, seems just fine. links aws-lc correctly :)
```console
$ ldd /nix/store/mrxr1x98giq8i063ln5sdhpmwmrnccxj-halloy-2026.10.1/bin/halloy
        linux-vdso.so.1 (0x00007c96fe5df000)
        libasound.so.2 => /nix/store/3w63mji8n67sca937innh488qjhawanh-alsa-lib-1.2.16.1/lib/libasound.so.2 (0x00007c96f84cb000)
        libxcb.so.1 => /nix/store/ki94jr21jvd1av42f3amibjmikwhz7z6-libxcb-1.17.0/lib/libxcb.so.1 (0x00007c96fe5ab000)
        libsqlite3.so => /nix/store/ylydwkhiq08ipqmw3xwdd6zivd9vbr7p-sqlite-3.54.0/lib/libsqlite3.so (0x00007c96f8315000)
        libzstd.so.1 => /nix/store/k9j95q6b9888dhfj4ymxxjh2m3ibdsyp-zstd-1.5.7/lib/libzstd.so.1 (0x00007c96f823e000)
        libcrypto-awslc.so.1 => /nix/store/finsqajylqbx3z3yxwf8ln8ms403a48m-aws-lc-5.14.0/lib/libcrypto-awslc.so.1 (0x00007c96f7e00000)
        libgcc_s.so.1 => /nix/store/4xqn7w1bzyqq6sbdwsa2kq6718vj9f6g-gcc-16.2.0-lib/lib/libgcc_s.so.1 (0x00007c96f7dd2000)
        libm.so.6 => /nix/store/754mnxiiif3q5jm5qvczm0a0d50bp9zf-glibc-2.44-57/lib/libm.so.6 (0x00007c96f7cb1000)
        libc.so.6 => /nix/store/754mnxiiif3q5jm5qvczm0a0d50bp9zf-glibc-2.44-57/lib/libc.so.6 (0x00007c96f7a00000)
        /nix/store/754mnxiiif3q5jm5qvczm0a0d50bp9zf-glibc-2.44-57/lib/ld-linux-x86-64.so.2 => /nix/store/fnbham638axrrfpkmkhrmkhs50d76cyh-glibc-2.44-79/lib64/ld-linux-x86-64.so.2 (0x00007c96fe5e1000)
        libpthread.so.0 => /nix/store/754mnxiiif3q5jm5qvczm0a0d50bp9zf-glibc-2.44-57/lib/libpthread.so.0 (0x00007c96fe5a2000)
        librt.so.1 => /nix/store/754mnxiiif3q5jm5qvczm0a0d50bp9zf-glibc-2.44-57/lib/librt.so.1 (0x00007c96fe59d000)
        libXau.so.6 => /nix/store/26dr6zj24xb28dgdybs7qxka8rphzqyz-libxau-1.0.12/lib/libXau.so.6 (0x00007c96fe597000)
        libXdmcp.so.6 => /nix/store/fndx5q2c3745k3mv7spgakzsih55q5jr-libxdmcp-1.1.5/lib/libXdmcp.so.6 (0x00007c96fe58f000)
        libz.so.1 => /nix/store/chbc3fmijyvb0nb60llgvdd9x7m71lm3-zlib-1.4/lib/libz.so.1 (0x00007c96f7c91000)
```

Reviewed-by: whispersofthedawn <whispersofthedawn@users.noreply.github.com>
