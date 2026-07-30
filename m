From: "xaltsc" <xaltsc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gomuks-{web,desktop}: synchronize updating gomuks-desktop with gomuks-web
Date: Thu, 30 Jul 2026 01:22:23 +0000
Message-ID: <547270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547270
X-GitHub-Login: xaltsc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR synchronizes updating two sister packages: `gomuks-web` and `gomuks-desktop`.

Both packages share the same source and repository, `src` and `version` (along with a few other attributes) are actually inherited in `gomuks-desktop` from `gomuks-web`, from which it depends anyways.

I have been told this was the better way to do it. The goal is that, whenever @r-ryantm  updates `gomuks-web`, it does the necessary things **IN THE SAME PR** to ensure that `gomuks-desktop` stays a valid package.

One quirk worth noting: I had to remove the `--commit` argument from the (original) `gomuks-web` update script as the update wouldn't progress further since it couldn't notice any diff, and would just assume that everything was up to date.

> [!IMPORTANT]
> This is rather urgent, as `gomuks` seems to release a new version each month. Next update of `gomuks-web` will break `gomuks-desktop` likely next week (that of 10/08/2026).

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
  - [X] Tested it with `nix-update -u gomuks-web`
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [X] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [X] Follows the [automation/AI policy].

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
GitHub: https://github.com/NixOS/nixpkgs/pull/547270
base-commit: b6ecd1bcfb9534c8b148babfc86f13f231ec3426
