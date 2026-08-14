From: "agilesteel" <agilesteel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/14] sbt: 1.12.13 -> 2.0.6, move to by-name, misc fixes
Date: Fri, 14 Aug 2026 21:11:50 +0000
Message-ID: <552788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552788
X-GitHub-Login: agilesteel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates sbt 1.12.13 → 2.0.6 ([changelog](https://github.com/sbt/sbt/releases/tag/v2.0.6)), moves it to `pkgs/by-name`, and fixes several long-standing issues. Supersedes #537442.

**The bump is less scary than it looks**: what nixpkgs packages is the *runner*, not the build tool a project uses — every project pins its own sbt in `project/build.properties`, which the 2.x runner reads and honours. Verified against a project pinned to 1.12.15: `sbt --version` reports runner 2.0.6, project 1.12.15, and the build works. Only a directory with no `build.properties` now defaults to 2.x.

- **`installCheckPhase` existed but never ran** (`doInstallCheck` was never set); it runs now (`--version --allow-empty`, offline), plus a `passthru.tests.version`.
- **`sbtn` was symlinked on every platform**, but upstream only ships native clients for three; on the others the foreign binary was silently skipped by autoPatchelf and shipped broken. It is now installed only where upstream ships one, and wrapped so `infocmp` (ncurses) is actually on its PATH — the previous `propagatedBuildInputs = [ ncurses ]` never reached a running sbt. Note: dependents no longer get ncurses in their environment.
- **`-java-home` is baked into `conf/sbtopts`**, so the jre this derivation is given is the one every sbt invocation runs on, with an eval-time assert for sbt 2's Java 17 floor.
- **License corrected bsd3 → asl20** (sbt has been Apache-2.0 for years); `meta.changelog` added; `platforms` follows the jre; adds myself as maintainer.
- **Update script added**: sbt keeps 1.x and 2.x alive at once and ships them the same day (v2.0.6 and v1.12.15 both landed 2026-08-07), so anything keyed on the most recently *published* release can propose a downgrade; the script picks the highest version from tags, filters RCs, and refuses to go backwards.
- `sbt-with-scala-native`: description now mentions the toolchain (it shares plain sbt's derivation name), and it wraps `sbtn` alongside `sbt`.

Built with `passthru.tests` on x86_64-linux for both `sbt` and `sbt-with-scala-native`; the runner exercised by hand against 1.x- and 2.x-pinned projects, including under a hostile `JAVA_HOME=/nonexistent`; `nixpkgs-vet` passes. One of nine independent per-tool cleanups of the Scala toolchain.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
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
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

Automation disclosure: the commits (see their `Assisted-by:` trailers) and this summary were prepared with assistance from Claude Code (Claude Opus 5). All changes were reviewed, built, and manually exercised by the author.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/552788
base-commit: 0f7470c543b6660c8f9df31b59d44314d481a5c2
