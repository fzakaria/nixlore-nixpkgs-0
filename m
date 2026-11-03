From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] openssl: avoid rebuild for `stdenv.targetPlatform.libc = "picolibc"`
Date: Tue, 03 Nov 2026 06:33:08 +0000
Message-ID: <582560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582560
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As pointed out [here](https://github.com/NixOS/nixpkgs/pull/537028#issuecomment-5771835773), it doesn't look like this guard is needed.

My guess is that the circular dependency it was avoiding got resolved by the time https://github.com/NixOS/nixpkgs/pull/537028 got merged.

I ran into this when cross-compiling picolibc and seeing that I had to now rebuild openssl (now with `separateDebugInfo = false`) and Python~

Before:
```sh
$ git checkout 2c2a25b34f09

$ nix-instantiate -I nixpkgs=$(git rev-parse --show-toplevel) \
    --expr '
        with import <nixpkgs> {
          crossSystem = {
            config = "arm-none-eabi";
            libc = "picolibc";
          };
        };
        buildPackages.openssl.out
    '
/nix/store/mwhv81w1y6k5f9v90j07wi18idg5f4yw-openssl-3.5.9.drv

$ nix-instantiate -I nixpkgs=$(git rev-parse --show-toplevel) \
    --expr '
        with import <nixpkgs> { };
        buildPackages.openssl.out
    '
/nix/store/bq8wrx4026xwb6x0xfh1xry0si7mmagk-openssl-3.5.9.drv
```
After:
```sh
$ git checkout 89aa9c4ad6d9

$ nix-instantiate -I nixpkgs=$(git rev-parse --show-toplevel) \
    --expr '
        with import <nixpkgs> {
          crossSystem = {
            config = "arm-none-eabi";
            libc = "picolibc";
          };
        };
        buildPackages.openssl.out
    '
/nix/store/bq8wrx4026xwb6x0xfh1xry0si7mmagk-openssl-3.5.9.drv

$ nix-instantiate -I nixpkgs=$(git rev-parse --show-toplevel) \
    --expr '
        with import <nixpkgs> { };
        buildPackages.openssl.out
    '
/nix/store/bq8wrx4026xwb6x0xfh1xry0si7mmagk-openssl-3.5.9.drv
```
## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/582560
base-commit: 0ee29677da8d596ca669e9e70332c6527486252d
