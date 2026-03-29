From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] msolve: guard SIMD instructions
Date: Sun, 29 Mar 2026 23:42:39 +0000
Message-ID: <504843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504843
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running `msolve` [built by Hydra](https://hydra.nixos.org/build/325188535) on my `x86_64-linux` laptop gives an illegal instruction error:
```sh
$ curl -sL https://gitlab.lip6.fr/eder/msolve-examples/-/raw/master/zero-dimensional/cp_d_3_n_4_p_2.ms -o cp_d_3_n_4_p_2.ms
$ nix run github:nixos/nixpkgs/96b35ef7a3cb2b14d7cffc39acb986a66bce3d9e#msolve -- -f ./cp_d_3_n_4_p_2.ms
[1]    537864 illegal hardware instruction (core dumped)  ...
```
As far as I can tell this is because the configure script checks for SSE and AVX support on the builder's CPU, see https://hydra.nixos.org/build/325188535/log (search for `checking whether AVX512-F is supported by the processor`).

Looking at https://github.com/algebraic-solving/msolve/blob/v0.9.5/m4/ax_ext.m4 I figured out the configureFlags to pass to avoid this impure behaviour.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/504843
base-commit: 640d1e328410e681826164cd345443f6101013d2
