From: "ElXreno" <ElXreno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] linux_xanmod: Sync config with upstream
Date: Sun, 19 Oct 2025 09:46:41 +0000
Message-ID: <453485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453485
X-GitHub-Login: ElXreno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream config (v6.17.3): https://gitlab.com/xanmod/linux/-/blob/6.17.3-xanmod1/CONFIGS/x86_64/config
Upstream config (6.12.53): https://gitlab.com/xanmod/linux/-/blob/6.12.53-xanmod1/CONFIGS/xanmod/gcc/config_x86-64-v1

Generate diff:
```sh
# For linux_xanmod_latest
curl https://gitlab.com/xanmod/linux/-/raw/6.17.3-xanmod1/CONFIGS/x86_64/config > /tmp/xanmod-6.17.3.config
diff $(nix build .#linuxKernel.packages.linux_xanmod_latest.kernel.configfile --print-out-paths --no-link) /tmp/xanmod-6.17.3.config -u

# For linux_xanmod
curl https://gitlab.com/xanmod/linux/-/raw/6.12.53-xanmod1/CONFIGS/xanmod/gcc/config_x86-64-v1 > /tmp/xanmod-6.12.53.config
diff $(nix build .#linuxKernel.packages.linux_xanmod.kernel.configfile --print-out-paths --no-link) /tmp/xanmod-6.12.53.config -u
```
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
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/453485
base-commit: 69351b804e52e2aacc6be078fcaea566cdb93a82
