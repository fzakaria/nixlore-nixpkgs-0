From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] openssl: support WASI
Date: Mon, 26 Oct 2026 10:27:56 +0000
Message-ID: <579168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579168
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pkgsCross.wasi32.openssl` does not build. The `Configure` script has no WASI target, and some parts of OpenSSL need APIs that WASI does not have. Many C packages need OpenSSL, so this blocks them on WASI.

This PR uses the `linux-generic32` target on WASI, and disables the features that need missing APIs: assembly, threads, sockets, `dlopen`, secure memory (`mmap`), the terminal password prompt and the Linux crypto engines. It builds only the libraries (`no-apps`), because the `openssl` executable needs `alarm` and `fork`. Thus the `bin` output is empty on WASI, and the `c_rehash` wrapper is not made. It links `libwasi-emulated-getpid`, because `libcrypto` calls `getpid`. This flag is also in `Libs.private` of the `.pc` files. The derivations for other platforms do not change.

## Tests

- `nix-instantiate` of `openssl`, `openssl_3_5` and `openssl_4_1` for native, `pkgsStatic`, `pkgsMusl`, `pkgsLLVM`, `pkgsCross.aarch64-multiplatform`, `pkgsCross.mingwW64`, `pkgsCross.riscv64` and `pkgsCross.x86_64-freebsd`: the same `.drv` paths as before.
- `pkgsCross.wasi32.openssl` and `pkgsCross.wasi32.openssl_4_1` build.
- In wasmtime, a small C program linked to `libssl` and `libcrypto` runs with both versions. It checks the SHA-256 of `abc` against the known value, gets random bytes from `RAND_bytes`, encrypts and decrypts with AES-256-GCM, and makes an `SSL_CTX` with `TLS_client_method`.

## Things done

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

Assisted-by: Claude:claude-opus-5-5

https://claude.ai/code/session_015HBu8nx6hF1s4JaR6hhLHk

---
GitHub: https://github.com/NixOS/nixpkgs/pull/579168
base-commit: 9e2dbb1324c1e36ac8f19bcfd6774edf68fb356f
