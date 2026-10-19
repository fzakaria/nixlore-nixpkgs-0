From: "WitteShadovv" <WitteShadovv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/13] portmaster, nixos/portmaster: fix updates, log permissions, config merge
Date: Mon, 19 Oct 2026 13:09:32 +0000
Message-ID: <575990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575990
X-GitHub-Login: WitteShadovv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes from a review of the package and the NixOS module. Each commit explains its change.

**Package**
- Also disable manual binary updates: "Check for Updates", `updates/check`, `updates/apply` and `portmaster-core update` still ran the binary updater. `updates/from-url` stays until 2.2.5, which removes it.
- Keep the desktop app at `lib/portmaster/portmaster`, where the core recognises its UI, so it gets the restricted "Portmaster User Interface" profile.
- Use `wrapGAppsHook3`, as the app is GTK 3: the closure shrinks from 1.2 GiB to 950 MiB.
- Regenerate the patches with context, fix `installCheckPhase` and make the zip archives reproducible.

**Module**
- Make the log directory `0700`; with `0755`, every local user could read the logs.
- Merge settings per flattened key: a nested spelling such as `core.apiKeys` next to the module's flat key made the value Portmaster used vary between starts.
- Use `core/listenAddress` from `settings` for the profile sync instead of always `127.0.0.1:817`.
- Fix the docs (Firefox example, `devmode`, systemd-resolved) and remove unit settings that have no effect with Portmaster 2.

**NixOS test**: fix the manual-config check, which never restarted the service, and add a smoke test with the real package.

**Testing**: built on x86_64-linux, and a `--check` rebuild is bit-for-bit identical. `nixosTests.portmaster` passes and the NixOS manual builds. Extra VM tests: no binaries are downloaded, the desktop app starts and gets its profile, and the profile sync works with custom API addresses. On my own NixOS machine with my regular configuration, the service, profiles, DNS, HTTPS and the desktop app work, the log directory is `0700`, and "Check for Updates" only updated the intel data.

AI disclosure: the review, the changes, the commit messages, this description and the testing were done with OpenCode(Claude Opus 5.5). I reviewed the changes and the results.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] [Package tests] at `passthru.tests`.
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/575990
base-commit: b501b3774725275375077eb5babd38ed4a688a94
