From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ripgrep-all: fix forced system libraries
Date: Tue, 03 Nov 2026 22:02:34 +0000
Message-ID: <582843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582843
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done
Failing in staging-next due to the forced devendoring of libraries. Also opportunistically devendored others I noticed.
https://github.com/NixOS/nixpkgs/issues/570943
```
❯ ldd result/bin/.*
result/bin/.rga-fzf-open-wrapped:
        linux-vdso.so.1 (0x00007d69a72aa000)
        libgcc_s.so.1 => /nix/store/myhwfdgqm39yms5clinafii9i1nmq43h-gcc-16.2.0-lib/lib/libgcc_s.so.1 (0x00007d69a7274000)
        libc.so.6 => /nix/store/r3hvhzl5fxhrgn0rfy5g7rda17702pj4-glibc-2.44-57/lib/libc.so.6 (0x00007d69a6c00000)
        /nix/store/r3hvhzl5fxhrgn0rfy5g7rda17702pj4-glibc-2.44-57/lib/ld-linux-x86-64.so.2 => /nix/store/pqyiidz5mi73wv5f91d48s9plcqyj5bz-glibc-2.44-57/lib64/ld-linux-x86-64.so.2 (0x00007d69a72ac000)
result/bin/.rga-fzf-wrapped:
        linux-vdso.so.1 (0x00007f1a4d765000)
        libgcc_s.so.1 => /nix/store/myhwfdgqm39yms5clinafii9i1nmq43h-gcc-16.2.0-lib/lib/libgcc_s.so.1 (0x00007f1a4d72f000)
        libc.so.6 => /nix/store/r3hvhzl5fxhrgn0rfy5g7rda17702pj4-glibc-2.44-57/lib/libc.so.6 (0x00007f1a4d000000)
        /nix/store/r3hvhzl5fxhrgn0rfy5g7rda17702pj4-glibc-2.44-57/lib/ld-linux-x86-64.so.2 => /nix/store/pqyiidz5mi73wv5f91d48s9plcqyj5bz-glibc-2.44-57/lib64/ld-linux-x86-64.so.2 (0x00007f1a4d767000)
result/bin/.rga-preproc-wrapped:
        linux-vdso.so.1 (0x000073d58d230000)
        libsqlite3.so => /nix/store/da0jhl7dj82flrp9wld11jp3pvs9raxa-sqlite-3.54.0/lib/libsqlite3.so (0x000073d58ca4a000)
        libzstd.so.1 => /nix/store/2a69456iqj6rzzc2ys7l2yypsv1w6l5m-zstd-1.5.7/lib/libzstd.so.1 (0x000073d58d151000)
        liblzma.so.5 => /nix/store/5n1qsd423q10dlscj3k4np04imfv4nm2-xz-5.8.4/lib/liblzma.so.5 (0x000073d58d11d000)
        libbz2.so.1 => /nix/store/930sd5x7lp8xnwvzk2fpzg5ffwbjgbcz-bzip2-1.0.8/lib/libbz2.so.1 (0x000073d58ca35000)
        libgcc_s.so.1 => /nix/store/myhwfdgqm39yms5clinafii9i1nmq43h-gcc-16.2.0-lib/lib/libgcc_s.so.1 (0x000073d58ca07000)
        libm.so.6 => /nix/store/r3hvhzl5fxhrgn0rfy5g7rda17702pj4-glibc-2.44-57/lib/libm.so.6 (0x000073d58c8e6000)
        libc.so.6 => /nix/store/r3hvhzl5fxhrgn0rfy5g7rda17702pj4-glibc-2.44-57/lib/libc.so.6 (0x000073d58c600000)
        /nix/store/r3hvhzl5fxhrgn0rfy5g7rda17702pj4-glibc-2.44-57/lib/ld-linux-x86-64.so.2 => /nix/store/pqyiidz5mi73wv5f91d48s9plcqyj5bz-glibc-2.44-57/lib64/ld-linux-x86-64.so.2 (0x000073d58d232000)
        libz.so.1 => /nix/store/kp68n1q6r8lzpf5mxjmfasn3zq2pql4x-zlib-1.3.2/lib/libz.so.1 (0x000073d58c8c7000)
        libpthread.so.0 => /nix/store/r3hvhzl5fxhrgn0rfy5g7rda17702pj4-glibc-2.44-57/lib/libpthread.so.0 (0x000073d58d114000)
result/bin/.rga-wrapped:
        linux-vdso.so.1 (0x0000775f89adb000)
        libsqlite3.so => /nix/store/da0jhl7dj82flrp9wld11jp3pvs9raxa-sqlite-3.54.0/lib/libsqlite3.so (0x0000775f8944a000)
        libzstd.so.1 => /nix/store/2a69456iqj6rzzc2ys7l2yypsv1w6l5m-zstd-1.5.7/lib/libzstd.so.1 (0x0000775f89373000)
        liblzma.so.5 => /nix/store/5n1qsd423q10dlscj3k4np04imfv4nm2-xz-5.8.4/lib/liblzma.so.5 (0x0000775f89a9f000)
        libbz2.so.1 => /nix/store/930sd5x7lp8xnwvzk2fpzg5ffwbjgbcz-bzip2-1.0.8/lib/libbz2.so.1 (0x0000775f89a88000)
        libgcc_s.so.1 => /nix/store/myhwfdgqm39yms5clinafii9i1nmq43h-gcc-16.2.0-lib/lib/libgcc_s.so.1 (0x0000775f89345000)
        libm.so.6 => /nix/store/r3hvhzl5fxhrgn0rfy5g7rda17702pj4-glibc-2.44-57/lib/libm.so.6 (0x0000775f89224000)
        libc.so.6 => /nix/store/r3hvhzl5fxhrgn0rfy5g7rda17702pj4-glibc-2.44-57/lib/libc.so.6 (0x0000775f89000000)
        /nix/store/r3hvhzl5fxhrgn0rfy5g7rda17702pj4-glibc-2.44-57/lib/ld-linux-x86-64.so.2 => /nix/store/pqyiidz5mi73wv5f91d48s9plcqyj5bz-glibc-2.44-57/lib64/ld-linux-x86-64.so.2 (0x0000775f89add000)
        libz.so.1 => /nix/store/kp68n1q6r8lzpf5mxjmfasn3zq2pql4x-zlib-1.3.2/lib/libz.so.1 (0x0000775f89a69000)
        libpthread.so.0 => /nix/store/r3hvhzl5fxhrgn0rfy5g7rda17702pj4-glibc-2.44-57/lib/libpthread.so.0 (0x0000775f89a62000)
```
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/582843
base-commit: 597f8f84c2b37fe825a7579066d7cd26b461aa00
