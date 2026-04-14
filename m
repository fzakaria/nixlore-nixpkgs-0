From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lib/systems: add C-SKY (csky) cross-compilation support
Date: Tue, 14 Apr 2026 21:17:44 +0000
Message-ID: <510104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510104
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add cross-compilation support for [C-SKY](https://en.wikipedia.org/wiki/C-SKY), a 32-bit little-endian embedded processor by T-Head/Alibaba with GCC (since 9), glibc (since 2.29), and Linux kernel (since 4.20) support.

Requires a new `gnuabiv2` ABI type (distinct from PowerPC's `gnuabielfv2`) and a `--with-abi` skip in GCC platform flags since C-SKY uses `--with-cpu`/`--with-endian`/`--with-float` instead.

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
  - [x] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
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
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

### Validation (`678b35583df6`)
```console
$ nix-instantiate --eval --strict --json lib/tests/systems.nix
[]
$ nix-build --no-out-link -A pkgsCross.csky.hello --option max-jobs 2
/nix/store/vi50mck118y7pkvsflmnhmxyjbfc3ncv-hello-csky-unknown-linux-gnuabiv2-2.12.3
```
AI assistance (patch, validation, description/template update): Pi (`gpt-6.2-sol`).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/510104
base-commit: 276ffc24b2c9cfc457b030ea22adea3cb8fbc5f3
