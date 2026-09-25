From: "sinavir" <sinavir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] grist-core: init at 1.7.19
Date: Fri, 25 Sep 2026 07:53:28 +0000
Message-ID: <566754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566754
X-GitHub-Login: sinavir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

init grist-core at 1.7.19

## Things done

This finally ends the series of WIP PRs (https://github.com/NixOS/nixpkgs/pull/305019, https://github.com/NixOS/nixpkgs/pull/322633, https://github.com/NixOS/nixpkgs/pull/376176) trying to package grist.

This PR includes grist-core packaging (including the proprietary "enterprise edition") as well as a module to run grist-core server with gvisor sandboxing. Other means of sandboxing are out of scope of this PR, as well as the other flavours of grist (namely grist-desktop, grist-static).

I'm not sure how to deal with the extra sources for the "enterprise" flavour, I did not find a way to set the url at build time in fetchzip, hence the custom fetcher. Similarly, I had to flatten my enterprise attrs since nix-update's `--custom-dep` flag do not allow nested attributes.

Many thanks to :
- @soyouzpanda for the initial package
- @RaitoBezarius for the pgrep debugging

Cc @soyouzpanda @RaitoBezarius and @adjivas who worked on this. Ask me if you want to be added as maintainers. Authors of previous PRs are also welcome.

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [x] Module addition: when adding a new NixOS module.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/566754
base-commit: e6340217c15f42fed215f1453686a9300746edab
