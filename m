From: "kakooch" <kakooch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] whisper: init at 0.128.0
Date: Thu, 02 Jul 2026 19:48:57 +0000
Message-ID: <537919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537919
X-GitHub-Login: kakooch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds the `whisper` CLI, a small Go command-line client for the Whisper network. `whisper` gives an agent a routable IPv6 identity and helps it resolve and connect; the command talks to a public HTTPS control API and needs no local daemon.

- Homepage: https://whisper.online
- Source: https://github.com/whisper-sec/whisper-cli (MIT)
- Upstream release: https://github.com/whisper-sec/whisper-cli/releases/tag/v0.128.0

### Notes for reviewers

- **Reclaims the `whisper` attribute.** A previous, unrelated `whisper` package was removed on 2026-05-01 and left a throw-alias in `pkgs/top-level/aliases.nix`. This PR removes that stale alias so the name can be used by this new, actively-maintained package. The two projects are unrelated; the binary this package installs is named `whisper`, so `whisper` is the natural attribute name.
- **New maintainer.** Adds `kakooch` (the upstream author) to `maintainers/maintainer-list.nix` and lists them as the package maintainer.
- The version is stamped at build time via `ldflags` (`-X .../internal/cli.Version=${version}`), so `whisper --version` matches the release tag. This is enforced at build time by `versionCheckHook`.
- `subPackages = [ "cmd/whisper" ]` builds only the CLI entrypoint.

### Automation/AI disclosure (per the Automation/AI policy)

This package and this pull request summary were prepared with the assistance of Claude Code (Opus 4.8) and reviewed by the maintainer before submission. The commit carries the required `Assisted-by: Claude Code (Opus 4.8)` trailer. Output was verified rather than taken on trust: the package builds locally, `whisper --version` prints `0.128.0`, and `nixpkgs-vet` validates the by-name structure (see below).

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [x] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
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
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/537919
base-commit: 74e70db4c72184f57763e76a7c8872903a71c4e3
