From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-bundle: Add missing system dependencies
Date: Sat, 07 Nov 2026 23:02:47 +0000
Message-ID: <584581.r5815474692@nixpkgs.nixlore.dev>
In-Reply-To: <584581@nixpkgs.nixlore.dev>
References: <584581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584581#pullrequestreview-5815474692
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

built, `ldd` shows the proper link, and tested a basic example. seems fine.

```console
$ ldd /nix/store/jx4nkly8bfypxx94mhd9y4w0icrjmdsq-cargo-bundle-0.12.0/bin/cargo-bundle
        linux-vdso.so.1 (0x00007bc827a34000)
        libssl.so.3 => /nix/store/3h4ifcg10i9j0kj5c0cmas23v15pc7cl-openssl-3.5.9/lib/libssl.so.3 (0x00007bc825edb000)
        libcrypto.so.3 => /nix/store/3h4ifcg10i9j0kj5c0cmas23v15pc7cl-openssl-3.5.9/lib/libcrypto.so.3 (0x00007bc825800000)
        libcrypto-awslc.so.1 => /nix/store/57mlpv4xradz30hx6g0wplma1qznb816-aws-lc-5.12.0/lib/libcrypto-awslc.so.1 (0x00007bc825200000)
        libgcc_s.so.1 => /nix/store/myhwfdgqm39yms5clinafii9i1nmq43h-gcc-16.2.0-lib/lib/libgcc_s.so.1 (0x00007bc8279fc000)
        libm.so.6 => /nix/store/r3hvhzl5fxhrgn0rfy5g7rda17702pj4-glibc-2.44-57/lib/libm.so.6 (0x00007bc8256df000)
        libc.so.6 => /nix/store/r3hvhzl5fxhrgn0rfy5g7rda17702pj4-glibc-2.44-57/lib/libc.so.6 (0x00007bc824e00000)
        /nix/store/r3hvhzl5fxhrgn0rfy5g7rda17702pj4-glibc-2.44-57/lib/ld-linux-x86-64.so.2 => /nix/store/r3hvhzl5fxhrgn0rfy5g7rda17702pj4-glibc-2.44-57/lib64/ld-linux-x86-64.so.2 (0x00007bc827a36000)
        libdl.so.2 => /nix/store/r3hvhzl5fxhrgn0rfy5g7rda17702pj4-glibc-2.44-57/lib/libdl.so.2 (0x00007bc8279f7000)
        libpthread.so.0 => /nix/store/r3hvhzl5fxhrgn0rfy5g7rda17702pj4-glibc-2.44-57/lib/libpthread.so.0 (0x00007bc8279f2000)
```

> Hm, don't mind this, but wonder why this didn't turn up automatically (i'm unfamiliar with nixpkgs infra but presumed hydra would let me know?)

unfortunately no, we have no good notification story for build failures. it's essentially either checking your hydra dashboard occasionally (which can be noisy), having it break your own system, or seeing someone else send an issue or a pr. a long-standing thing that everyone would like to fix, but no one has done the (technical *and* social) work for yet :)

> Also makes me wonder if it could avoid the dependency, got up some new PRs

it looks like upstream is oriented around native-tls pretty hard, so it'd probably indeed be good to see if they can switch to that instead of rustls/aws-lc right now. but it is actually getting pulled in atm (and it gets linked into the binary), so let's go with this for now.

Reviewed-by: whispersofthedawn <whispersofthedawn@users.noreply.github.com>
