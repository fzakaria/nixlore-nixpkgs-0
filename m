From: "pkpbynum" <pkpbynum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] nixos/nix: Support local-only store
Date: Mon, 29 Jun 2026 16:32:38 +0000
Message-ID: <536721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536721
X-GitHub-Login: pkpbynum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

Restructures options under the `nix`, `nix-daemon`, and `lix` modules to support NixOS configurations that are not running the Nix daemon. The value is you can manage your machine via Nix, but without the added complexity/security surface of the daemon. I tried to implement this with `nix.enable = false`, but this does not work because other critical modules depend on that option ([e.g.](https://github.com/NixOS/nixpkgs/blob/b051529a7681b482a0fa166de932ed9fb54f7520/nixos/modules/system/activation/activation-script.nix#L281)).

This PR is easiest to review per-commit. Pointed to `staging-nixos` because this rebuilds NixOS tests due to module ordering.

Changes:
- Moves options & related config that are need for the `local` store type out of `nix-daemon` module and into `nix` module.
- Removes now duplicated settings from `lix`.
- Adds VM tests for `nix-local-store` and `lix`
- Adds assertions to `lix` and `nix-daemon` modules that require `nix` to be enabled, maintaining pre-existing invariant

Full disclosure, I do not use Lix--I just added the VM test as a quick sanity check. This change also inherently ties the Nix and Lix projects together via shared settings in the `nix` module--but that still seems to be valid today.

No AI used.

- Built on platform:
  - [ ] x86_64-linux
  - [x] aarch64-linux
  - [ ] aarch64-darwin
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
GitHub: https://github.com/NixOS/nixpkgs/pull/536721
base-commit: 7443a1973d0bf46ba8feffcba4d5715f22cfd45d
