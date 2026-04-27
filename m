From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] minimal-bootstrap: shrink bootstrap closure
Date: Mon, 27 Apr 2026 05:15:26 +0000
Message-ID: <513872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513872
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Two commits trimming the bootstrap chain's self-size from **1.45 GB to ~870 MB (−40 %)**. End-to-end verified: `stdenv.minimal-bootstrap.test` passes and `pkgs.hello` builds via stages 1–4 and runs.

`minimal-bootstrap: trim gcc/python/binutils/coreutils configure flags` adds `--enable-checking=release` and `--disable-{libgomp,libquadmath,libitm,libvtv,libssp,libatomic,libstdcxx-pch,nls}` to all GCCs (those runtime libs are unused by the stdenv); switches gcc-4.6{,-cxx} to `install-strip`; adds `--disable-nls` to binutils + coreutils; adds `--disable-test-modules --without-ensurepip --without-static-libpython` to python.

`minimal-bootstrap: post-install trim of locale data, docs, and unused extension modules` removes content nothing between minimal-bootstrap and stage 4 ever uses: glibc `share/i18n` + `lib/gconv` (`localedef` and `iconv()` against the bootstrap glibc are never invoked downstream); python `lib-dynload/{_decimal,_socket,_asyncio,_hashlib,_blake2,_sha*,_md5,_hmac,CJK codecs,_zoneinfo,_lsprof,syslog}` plus `idlelib`/`tkinter`/`turtle*`/`ensurepip` (glibc's build-time scripts only use `os`/`re`/`subprocess`/`argparse`/`pathlib`); binutils `bin/{gprof,addr2line,elfedit}`; and `share/{info,man}` and gcc `share/gcc-*/python` (libstdc++ gdb pretty-printers).

| derivation | self before | self after |
|---|---:|---:|
| python | 374.8 MB | 90.0 MB |
| gcc46-cxx | 156.8 MB | 49.0 MB |
| gcc46 | 91.5 MB | 23.2 MB |
| binutils | 93.0 MB | 64.8 MB |
| binutils-static | 67.8 MB | 42.8 MB |
| gcc-latest | 169.1 MB | 142.7 MB |
| gcc-glibc | 164.8 MB | 138.7 MB |
| gcc10 | 117.2 MB | 97.4 MB |
| glibc | 59.0 MB | 19.5 MB |

Wall-time on the heavy GCCs drops too: gcc46-cxx 266 → 228 s (−14 %), glibc 445 → 402 s (−10 %), gcc-latest 775 → 732 s (−6 %).

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/513872
base-commit: cfe7ceec4425ebaadc5a457471e3b25c56bbd6a6
