From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] rocmPackages.rocblas: move tests and benchmarks to passthru.tests
Date: Tue, 21 Oct 2025 04:33:59 +0000
Message-ID: <454088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454088
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #454079. Test and bench data bloated rocblas' closure size by around 1.1G.

Before:
```log
$ nix path-info --size -h github:nixos/nixpkgs/master#rocmPackages.rocblas
/nix/store/smy4a23mx4zzyvhrwfksdp2p8ffqh3qf-rocblas-6.4.3          1.7G
$ nix path-info --closure-size -h github:nixos/nixpkgs/master#llama-cpp-rocm
/nix/store/hz1dz57qwq9dzmlwmsvy163ay64j66lc-llama-cpp-6782         4.2G
```
After:
```shell
$ nix path-info --size -h .#rocmPackages.rocblas
/nix/store/nhr7h2fc5qj4p546yl5gc274nwxgdrkr-rocblas-6.4.3        677.5M
$ nix path-info --closure-size -h .#llama-cpp-rocm
/nix/store/pjyiwpi84jj9nljmk3nwhkmr887dcvig-llama-cpp-6782         3.1G
```
## Things done

- Built on platform:
  - [x] x86_64-linux
- Tested, as applicable:
  - [x] [Package tests] at `passthru.tests`.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
  - Tested langle mangle inference on gfx90a (MI210)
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
GitHub: https://github.com/NixOS/nixpkgs/pull/454088
base-commit: 1321f1b2c4afbcb74c8b324d301bd13b4448474f
