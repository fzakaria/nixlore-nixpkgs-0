From: "deadbaed" <deadbaed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] opencloud: introduce opencloud-production package
Date: Fri, 21 Aug 2026 10:22:28 +0000
Message-ID: <555011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555011
X-GitHub-Login: deadbaed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After PRs https://github.com/NixOS/nixpkgs/pull/549569 and https://github.com/NixOS/nixpkgs/pull/553618 updating opencloud to the "production" release as defined in [upstream's release cycle](https://docs.opencloud.eu/docs/admin/resources/lifecycle/), I was wondering if it was possible to re-create what was done in `pkgs/by-name/fo/forgejo` but for opencloud, I also noticed discussion about that in https://github.com/NixOS/nixpkgs/issues/480792.

I started out by putting all the existing .nix files into a single package.nix, and parametrizing it bit by bit. I am not sure if having 3 derivations in a single package.nix is accepted in nixpkgs, please let met know if there is a better way of doing things.

In the `nix-update-script` arguments I set the version regex to follow what upstream has been doing so far, I tested the regex and works as expected.

If it helps, the review can be done commit by commit: I tried to separate work into individual commits as much as possible.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/555011
base-commit: 4f3a24c7e2ba47279c058b466c3cddebcad22f08
