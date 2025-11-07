From: "elliotberman" <elliotberman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] kernel: modules-closure: allowMissing can be an array of module names
Date: Fri, 07 Nov 2025 22:15:15 +0000
Message-ID: <459588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459588
X-GitHub-Login: elliotberman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am building a minified kernel for an arm64 machine without autoModules = true and which has LUKS enabled. LUKS would like to make cryptd available to loaded in the initrd and [does so by adding](https://github.com/NixOS/nixpkgs/blob/63b93d777c5c593eb25aa5331810823bd373d3d3/nixos/modules/system/boot/luksroot.nix#L1135-L1140) it to boot.initrd.availableKernelModules. The default configuration for arm64 does not enable CONFIG_CRYPTD and the module is not built. makeModuleClosure does not allow modules to be missing by default, thus the shrunk modules closure fails to build. I can set boot.initrd.allowMissingModules = true, but I'd still like to audit/understand which modules are missing and either bless them to be missing or ensure the module is built. Update "allowMissing" to be either a bool or (new) a list of modules which can be missing.

## Things done

I played with nixos/tests/systemd-repart.nix to add a stand-in driver (e.g. foobar) and tested `allowMissingModules = false`, `= true`, `= [ "foobar" ]`, `= [ "foo" ]`

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/459588
base-commit: 0036a1cdc01723fed7b4fa052380d6c3c3ccc943
