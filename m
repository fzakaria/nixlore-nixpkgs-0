From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] servo: use system aws-lc, jemalloc, sqlite, and zstd
Date: Tue, 03 Nov 2026 03:26:17 +0000
Message-ID: <582530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582530
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

we now force rust packages/anything using the cargo setup hook to use our system versions of some common libraries. this fixes the build on current staging-next.

https://hydra.nixos.org/build/351857464

```console
$ ldd /nix/store/jb3shpw8jgwfxpid3a6vnp3y2v7wqlyk-servo-0.7.0/bin/.servoshell-wrapped
        linux-vdso.so.1 (0x000077c930f90000)
        libudev.so.1 => /nix/store/5j2w6s0j5jnjdb07qcgka29lblnrszrf-systemd-minimal-libs-262/lib/libudev.so.1 (0x000077c930f1b000)
        libsqlite3.so => /nix/store/da0jhl7dj82flrp9wld11jp3pvs9raxa-sqlite-3.54.0/lib/libsqlite3.so (0x000077c92824a000)
        libzstd.so.1 => /nix/store/2a69456iqj6rzzc2ys7l2yypsv1w6l5m-zstd-1.5.7/lib/libzstd.so.1 (0x000077c928173000)
        libstdc++.so.6 => /nix/store/myhwfdgqm39yms5clinafii9i1nmq43h-gcc-16.2.0-lib/lib/libstdc++.so.6 (0x000077c927e00000)
        libz.so.1 => /nix/store/kp68n1q6r8lzpf5mxjmfasn3zq2pql4x-zlib-1.3.2/lib/libz.so.1 (0x000077c930efa000)
        libfontconfig.so.1 => /nix/store/rbppbs3qnv7as8wnz7mn5h4wx0wjq4yn-fontconfig-2.18.3-lib/lib/libfontconfig.so.1 (0x000077c9280f6000)
        libcrypto-awslc.so.1 => /nix/store/w7kxzy3gcall1vqhlmh3gfhpw9n69pxc-aws-lc-5.12.0/lib/libcrypto-awslc.so.1 (0x000077c927800000)
        libjemalloc.so.2 => /nix/store/1l4z3jnbsavk63xvrqsz8m5sb49bci0j-jemalloc-5.4.0/lib/libjemalloc.so.2 (0x000077c927624000)
        libgcc_s.so.1 => /nix/store/myhwfdgqm39yms5clinafii9i1nmq43h-gcc-16.2.0-lib/lib/libgcc_s.so.1 (0x000077c930eca000)
        libm.so.6 => /nix/store/r3hvhzl5fxhrgn0rfy5g7rda17702pj4-glibc-2.44-57/lib/libm.so.6 (0x000077c927cdf000)
        libc.so.6 => /nix/store/r3hvhzl5fxhrgn0rfy5g7rda17702pj4-glibc-2.44-57/lib/libc.so.6 (0x000077c927400000)
        /nix/store/r3hvhzl5fxhrgn0rfy5g7rda17702pj4-glibc-2.44-57/lib/ld-linux-x86-64.so.2 => /nix/store/r3hvhzl5fxhrgn0rfy5g7rda17702pj4-glibc-2.44-57/lib64/ld-linux-x86-64.so.2 (0x000077c930f92000)
        libfreetype.so.6 => /nix/store/92ymwd3gpjn4gf4gs9rhddmy3wi4zsb4-freetype-2.14.3/lib/libfreetype.so.6 (0x000077c92731d000)
        libexpat.so.1 => /nix/store/40ixrl4ppcv6xa7r17pqxrllb9wj3b6s-expat-2.9.0/lib/libexpat.so.1 (0x000077c9280c2000)
        libpthread.so.0 => /nix/store/r3hvhzl5fxhrgn0rfy5g7rda17702pj4-glibc-2.44-57/lib/libpthread.so.0 (0x000077c930ec3000)
        libbz2.so.1 => /nix/store/930sd5x7lp8xnwvzk2fpzg5ffwbjgbcz-bzip2-1.0.8/lib/libbz2.so.1 (0x000077c927cca000)
        libpng16.so.16 => /nix/store/d7pn11xv3qyfdfx33fgwvcqlnxhlnhpj-libpng-apng-1.6.59/lib/libpng16.so.16 (0x000077c927c8a000)
        libbrotlidec.so.1 => /nix/store/sx0fyd6228r3m84d5bccs6d5kz81lh9n-brotli-1.2.1-lib/lib/libbrotlidec.so.1 (0x000077c927c7a000)
        libbrotlicommon.so.1 => /nix/store/sx0fyd6228r3m84d5bccs6d5kz81lh9n-brotli-1.2.1-lib/lib/libbrotlicommon.so.1 (0x000077c927c57000)
```

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] [Package tests] at `passthru.tests`.
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/582530
base-commit: 8be68059e481c52465601cebcf008968c3f9d77e
