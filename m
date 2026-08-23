From: "andrewgazelka" <andrewgazelka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ix: init at 0-unstable-2026-08-20
Date: Sun, 23 Aug 2026 07:02:05 +0000
Message-ID: <555649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555649
X-GitHub-Login: andrewgazelka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds the `ix` CLI (https://ix.dev): boot and manage ix VMs.

Upstream distributes the CLI only as self-contained prebuilt binaries (static-pie on Linux) published at content-addressed URLs — the binary's sha256 digest is the URL path segment (digests listed in https://ix.dev/cli/manifest.json), so a release never mutates an existing URL and pinned nixpkgs revisions stay fetchable indefinitely. Upstream has no versioned releases; builds are date-stamped (`ix --version` → `ix 2026-08-20T16:49:03Z (a4ef7254bb)`), hence the `0-unstable-YYYY-MM-DD` version scheme, with an update script that reads the manifest.

I am the upstream author/owner of ix.dev; fetching/redistributing these binaries is permitted. `license = unfree` since no source is published.

**AI disclosure (per the automation/AI policy):** the package and this PR text were written with Claude Code 2.1.228 (Anthropic Claude Fable 5) under my direction; I reviewed the contribution before submission. The commit carries the `Assisted-by:` trailer.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux (evaluates; not built — no hardware at hand)
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`. (`ix --version` runs in `installCheckPhase` and was run manually on both built platforms; update script tested in both directions.)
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
GitHub: https://github.com/NixOS/nixpkgs/pull/555649
base-commit: df108e90e7b3e8fb62d6ac4bdd5bcebbad262cbd
