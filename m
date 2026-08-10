From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] pkgs/config: remove types.uniq from nixpkgs config options
Date: Mon, 10 Aug 2026 18:35:46 +0000
Message-ID: <551224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551224
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Context: nixos and nixpkgs use different merge behaviors. Nixos implements a custom pre-merge behavior which leads to surprises.

In the current state wrapping with types.uniq is a no-op for nixos. But not for bare nixpkgs.

 The pre-merge behavior in `nixpkgs.nix` unifies definitions into a single one so 'uniq' never fires.
Enforcing uniq on a bool is also overly restrictive.

This commit relaxes this constraint. So once we enable normal module merging it doesn't cause regressions

Should probably go in after #551178 which contains a test suite.

This should prevent what happend here: https://github.com/NixOS/nixpkgs/pull/523622#issuecomment-5232666064
@SuperSandro2000 reported:
```nix
 error: The option `allowNonSource' is defined multiple times while it's expected to be unique.

 Definition values:
 - In `/nix/store/zh08c04chc1ngacnhj45f75j5ygjrc8g-source/flake.nix': false
    - In `/nix/store/wdzkiqnnyl08x973l469ig6s9fnknz9y-source/modules/base.nix': false
```
Two times the same value; Currently `uniq` is broken, because its undermined by the custom pre-merge logic in 'nixpkgs.nix'
Once we use a regular module `uniq` takes precendence and users get this message.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/551224
base-commit: 2fcb964de67fcf60b43471c55d5d99e61a9ccb5a
