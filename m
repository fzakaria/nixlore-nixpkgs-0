From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.vegafusion: use system Rust libraries
Date: Sun, 08 Nov 2026 19:00:04 +0000
Message-ID: <585024.r5819197265@nixpkgs.nixlore.dev>
In-Reply-To: <585024@nixpkgs.nixlore.dev>
References: <585024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585024#pullrequestreview-5819197265
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

builds and passes tests on x86_64-linux, zstd dep is indeed there: https://github.com/vega/vegafusion/blob/7a40b506fb16be6e9423723d3ffa5539a9cccd15/Cargo.lock#L5872. thanks!

```console
$ ldd /nix/store/4b5q0hlh9arqnwyrix4jz26xqihjq5x4-python3.14-vegafusion-2.0.3/lib/python3.14/site-packages/vegafusion/_vegafusion.abi3.so
        linux-vdso.so.1 (0x0000797b5fb61000)
        libzstd.so.1 => /nix/store/2a69456iqj6rzzc2ys7l2yypsv1w6l5m-zstd-1.5.7/lib/libzstd.so.1 (0x0000797b5fa82000)
        libgcc_s.so.1 => /nix/store/myhwfdgqm39yms5clinafii9i1nmq43h-gcc-16.2.0-lib/lib/libgcc_s.so.1 (0x0000797b5fa54000)
        libm.so.6 => /nix/store/r3hvhzl5fxhrgn0rfy5g7rda17702pj4-glibc-2.44-57/lib/libm.so.6 (0x0000797b5d0df000)
        libc.so.6 => /nix/store/r3hvhzl5fxhrgn0rfy5g7rda17702pj4-glibc-2.44-57/lib/libc.so.6 (0x0000797b5ce00000)
        /nix/store/r3hvhzl5fxhrgn0rfy5g7rda17702pj4-glibc-2.44-57/lib64/ld-linux-x86-64.so.2 (0x0000797b5fb63000)
```

Reviewed-by: whispersofthedawn <whispersofthedawn@users.noreply.github.com>
