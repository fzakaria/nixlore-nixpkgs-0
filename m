From: "connor-grady" <connor-grady@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] nixos/qui: configure via environment variables
Date: Sun, 21 Jun 2026 19:12:48 +0000
Message-ID: <533995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533995
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Supersedes #525437, implementing the approach discussed in that thread.

- qui is now configured through `QUI__*` environment variables instead of a `config.toml` rendered into the Nix store and installed into the state directory on each start.
- Config now supports simultaneous declarative Nix settings and imperative UI settings, with Nix taking precedence.
- The module seeds a default config once with qui's `generate-config` subcommand, but otherwise does not touch the `config.toml`.
- `services.qui.secretFile` is renamed to `services.qui.settings.sessionSecretFile`. The `config.toml` does not support a file-path variant of `sessionSecret`, but qui does bind `QUI__SESSION_SECRET_FILE`. The relocation better comports with upstream docs and prevents collisions between the two locations.
- `services.qui.settings.sessionSecretFile` is now optional. If unset, `generate-config` generates a persistent random session secret.
- Tests are rewritten to cover the new environment variable configuration delivery and session secret delivery vs. self-generation.

One thing worth discussing: now that the session secret is passed directly via `QUI__SESSION_SECRET_FILE`, the `LoadCredential=` machinery might be more trouble than it's worth. I kept it for now, and it works as-is, but it's a bit clunky. Pointing directly at a configured path (and letting users set `LoadCredential=` themselves if desired) might be a better solution, at the expense of sandboxing by default.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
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
  - [x] Module update: when the change is significant.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/533995
base-commit: 9cbd54c4ff9a1127e93893949458f88d783f2284
