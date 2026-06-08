From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/forgejo-runner: init
Date: Mon, 08 Jun 2026 18:37:15 +0000
Message-ID: <529621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529621
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alternative to #496325.

Highly opinionated, but open to rework large parts of it.

I'll approach upstream to suggest `uuid_url` similar to `token_url`. That would allow us to drop the hack in the VM test and is arguably more compatible with the NixOS deployment primitives overall.

We could also consider making `cfg.instances.<name>.configFile` together with `cfg.instances.<name>.isDocker` public, but I am personally not entirely sold on that yet.

The runner mode *ephemeral* is not supported. `forgejo-runner` will refuse to start if an ephemeral UUID and Token pair is specified. We can add support for that in the future.

And finally, I would like to truly drop support for running `nixos/gitea-actions-runner` with `pkgs.forgejo-runner` in `26.11` or maybe the release after that (`27.05`?) and remove the `gitMinimal` wrapper in https://github.com/NixOS/nixpkgs/blob/5ace65c45d2c85d96337ad9d8d9c8f51251d558e/pkgs/by-name/fo/forgejo-runner/package.nix#L91-L92.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/529621
base-commit: b791d91fd153497532a22d04e2f875ac547f5db4
