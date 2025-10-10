From: "dinvlad" <dinvlad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] kata-runtime: 3.16.0 -> 3.21.0
Date: Fri, 10 Oct 2025 02:57:33 +0000
Message-ID: <450535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450535
X-GitHub-Login: dinvlad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is an upgrade of kata-runtime package from 3.16.0 to 3.21.0, along with associated QEMU VM image whose kernel is now 6.12.47 (from 6.12.22).

This is a follow-up to previously merged https://github.com/NixOS/nixpkgs/pull/404480

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux (only sha256)
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
  - [x] there are no package tests in the original package, but I tested that both nix-build -A kata-runtime and nix-build -A kata-runtime.kata-images complete successfully
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
    ```
    /nix/store/008rcik73c1cacwjvzr3lscxqqg9na9v-kata-runtime-3.21.0/bin/kata-runtime --version
    kata-runtime  : 3.21.0
    commit   : <<unknown>>
    OCI specs: 1.2.1
    
    /nix/store/008rcik73c1cacwjvzr3lscxqqg9na9v-kata-runtime-3.21.0/bin/kata-monitor --version
    kata-monitor
    Version:       0.3.0
    Go version:    go1.25.1
    Git commit:
    OS/Arch:       linux/amd64
    
    /nix/store/008rcik73c1cacwjvzr3lscxqqg9na9v-kata-runtime-3.21.0/bin/containerd-shim-kata-v2 --version
    Kata Containers containerd shim (Golang): id: "io.containerd.kata.v2", version: 3.21.0, commit:
    
    docker run --rm --runtime io.containerd.kata.v2 alpine uname -r
    6.12.47
    ```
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

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/450535
base-commit: b3f7af21cb6e4630786f212e3c18cff14a6cf9db
