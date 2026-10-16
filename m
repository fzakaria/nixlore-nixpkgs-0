From: "kunkka19xx" <kunkka19xx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] lookapp: 0.7.1 -> 0.7.5
Date: Fri, 16 Oct 2026 07:34:04 +0000
Message-ID: <574744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574744
X-GitHub-Login: kunkka19xx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### What changes:

- Builds `apps/linows/gpui` - the shell that ships since 0.7.3. 
**WebKitGTK, GTK** and friends are dropped. inputs are now what **gpui** links, plus an **rpath** for the Vulkan loader, libglvnd and libwayland, which wgpu and the Wayland client open at runtime.

- The lockfile carries one git dependency, `gpui_ce_wgpu` from kunkka19xx/gpui-ce.
It is the proposed upstream pipeline-cache change for gpui-ce and goes away once that lands in a release.

- Adds **aarch64-darwin**

- Adds `update.sh` which runs `nix-update` for Linux and prefetches the darwin zip, since that fetchurl cannot be built from a Linux updater.

### Tested: 

`nix-build -A lookapp` on x86_64-linux (tests pass), `lookapp --version`, `nixpkgs-vet`, `nixfmt`. Not tested on a Mac yet.

cc @Teamofeyy

Changelog: https://github.com/kunkka19xx/look/releases/tag/v0.7.5


## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/574744
base-commit: 38bcbabb8801324c9b373b40d13a7f924b1d1f58
