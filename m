From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ark: use system zstd
Date: Sun, 08 Nov 2026 19:25:56 +0000
Message-ID: <585056.r5819318474@nixpkgs.nixlore.dev>
In-Reply-To: <585056@nixpkgs.nixlore.dev>
References: <585056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585056#pullrequestreview-5819318474
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

indeed, upstream links zstd: https://github.com/posit-dev/ark/blob/70885c73e80360b55b96cbcc4657cfa2263e6654/Cargo.toml#L147.

we don't have the rest of the tools to test this, but this builds and seems to run just fine on x86_64-linux.

```console
$ ldd /nix/store/hj52pjjni7h81kkbzx2lj9g7wva8nzgr-ark-0.1.252/bin/.ark-wrapped
        linux-vdso.so.1 (0x0000746146f3f000)
        libzstd.so.1 => /nix/store/2a69456iqj6rzzc2ys7l2yypsv1w6l5m-zstd-1.5.7/lib/libzstd.so.1 (0x0000746146e60000)
        libstdc++.so.6 => /nix/store/myhwfdgqm39yms5clinafii9i1nmq43h-gcc-16.2.0-lib/lib/libstdc++.so.6 (0x0000746145600000)
        libgcc_s.so.1 => /nix/store/myhwfdgqm39yms5clinafii9i1nmq43h-gcc-16.2.0-lib/lib/libgcc_s.so.1 (0x00007461459d2000)
        libm.so.6 => /nix/store/r3hvhzl5fxhrgn0rfy5g7rda17702pj4-glibc-2.44-57/lib/libm.so.6 (0x00007461454df000)
        libc.so.6 => /nix/store/r3hvhzl5fxhrgn0rfy5g7rda17702pj4-glibc-2.44-57/lib/libc.so.6 (0x0000746145200000)
        /nix/store/r3hvhzl5fxhrgn0rfy5g7rda17702pj4-glibc-2.44-57/lib/ld-linux-x86-64.so.2 => /nix/store/r3hvhzl5fxhrgn0rfy5g7rda17702pj4-glibc-2.44-57/lib64/ld-linux-x86-64.so.2 (0x0000746146f41000)
```

thanks!

Reviewed-by: whispersofthedawn <whispersofthedawn@users.noreply.github.com>
