From: "connor-grady" <connor-grady@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] whisparr_3: init at 3.6.2-release.1727
Date: Mon, 13 Jul 2026 22:21:32 +0000
Message-ID: <541612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541612
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds `whisparr_3`: [Whisparr v3](https://github.com/Whisparr/Whisparr-Eros), an adult video collection manager for Usenet and BitTorrent. It is built from source with `buildDotnetModule`, matching the `radarr`/`sonarr`/`lidarr`/`prowlarr` packaging in Nixpkgs, and the build runs upstream's .NET unit tests, excluding the integration/manual categories and a few sandbox-incompatible cases.

The existing `whisparr` package is renamed to `whisparr_2` but kept as an alias for backward compatibility.

The existing `services.whisparr` NixOS module can be reused by setting `services.whisparr.package = pkgs.whisparr_3`, so no new module is added. That being said, v2 and v3 have separate databases and incompatible library structures, so the default package remains `whisparr_2`.

`passthru.tests.whisparr_2` and `passthru.tests.whisparr_3` run basic smoke-tests of their respective package using the shared NixOS module.

`__structuredAttrs` and `strictDeps` were added to `whisparr_2` to satisfy CI after the rename.

Resolves #456635. Supersedes #456648, which updated `whisparr` in place from v2 to v3 on the prebuilt-tarball derivation.

Assisted-by: Claude Code (Claude Opus 4.8)

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [x] Package update: when the change is major or breaking.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/541612
base-commit: 42b6c9dcfc912918101d29cd6d327d780aa008a7
