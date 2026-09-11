From: "stephen-huan" <stephen-huan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] texpresso: 0.1-unstable-2026-04-02 -> 0.1-unstable-2026-07-22
Date: Fri, 11 Sep 2026 02:08:24 +0000
Message-ID: <562080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562080
X-GitHub-Login: stephen-huan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently texpresso (with Tectonic backend) fails on [`simple.tex`](https://github.com/let-def/texpresso/blob/4e4eaad7c750bcc87aa0f61b87985e5330a8b7ba/test/simple.tex) with the following message:
```
[info] working directory: /home/slhuan/Downloads
[info] executable path: /nix/store/y48kxdj5dih50j4kciszf9h3vkbm1d0y-texpresso-0.1-unstable-2026-04-02/bin/texpresso
[info] document path: /home/slhuan/Downloads
[info] document name: simple.tex
texpresso logo: 412x412
sh: line 1: kpsewhich: command not found
Exit code: 32512
note: "version 2" Tectonic command-line interface activated
note: not in a document workspace; using the built-in default bundle
tectonic bundle: indexing succeeded (0 entries)

note: "version 2" Tectonic command-line interface activated
note: not in a document workspace; using the built-in default bundle
[fatal] cannot find tectonic nor kpsewhich (texlive)(please make sure at least one of them is installed and visible in PATH)
```
Not sure exactly what is going on, but I did notice the Tectonic bundle format changed in 0.17.0. In any case, https://github.com/let-def/texpresso/issues/138 seems to fix the issue. Updated and added an update script to make bumps easier in the future.

Update generated with
```sh
nix-shell maintainers/scripts/update.nix --argstr package texpresso
```
cc @doronbehar

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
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
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/562080
base-commit: c320b9607c14419236aa9151a3d3a73e23bbd090
