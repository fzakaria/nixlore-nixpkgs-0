From: "FabricSoul" <FabricSoul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] xadrian: init at 1.5.1
Date: Tue, 23 Jun 2026 11:39:35 +0000
Message-ID: <534558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534558
X-GitHub-Login: FabricSoul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds Xadrian, a factory complex calculator for the games X3: Terran Conflict and X3: Albion Prelude. Homepage: https://github.com/kayahr/xadrian

The 1.5.1 *source* release cannot be built: it depends on `de.ailis:oneinstance`, only ever published to `nexus.ailis.de` (now offline) and absent from Maven Central. This packages the upstream **prebuilt release artifacts** instead — the `-unix.tar.bz2` jars on Linux, the `.app` bundle on Darwin — wrapped with a nixpkgs JRE (`sourceProvenance = [ binaryBytecode ]`). On Darwin the bundle's obsolete Apple Java 6 `JavaApplicationStub` (broken on modern macOS, no arm64) is replaced with a `makeBinaryWrapper` JRE launcher.

> **AI disclosure:** this contribution (package, commits, and this summary) was prepared with the assistance of Claude Code (Claude Opus 4.8). All output was reviewed and tested by the submitter, who is accountable for it. Commits carry `Assisted-by:` trailers.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR (`1 package built: xadrian` on x86_64-linux; aarch64-darwin verified separately on real Apple Silicon hardware).
- [x] Tested basic functionality of all binary files (GUI launches: under Xvfb on x86_64-linux; via `open` of the `.app` in a real aarch64-darwin desktop session).
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/534558
base-commit: d2b6dbc0aa570a1db6ea0778c2930841523b4e1b
