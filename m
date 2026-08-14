From: "agilesteel" <agilesteel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] mill: 1.1.7 -> 1.1.8, rework update script
Date: Fri, 14 Aug 2026 21:09:00 +0000
Message-ID: <552787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552787
X-GitHub-Login: agilesteel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates mill 1.1.7 → 1.1.8 ([release](https://github.com/com-lihaoyi/mill/releases/tag/1.1.8)) and fixes what the update surfaced:

- **`preferLocal = true` was a typo** — the real attribute is `preferLocalBuild`, so the hint had been inert.
- **`JAVA_HOME` was wrong twice over**: `--set-default JAVA_HOME "${jre}"` pointed at the package root (a valid `JAVA_HOME` is `${jre.home}`, i.e. `lib/openjdk`), and `--set-default` meant any ambient `JAVA_HOME` silently defeated `mill.override { jre = ...; }`. Now `--set JAVA_HOME "${jre.home}"`. Projects still choose their own JDK the supported way (`.mill-jvm-version`).
- **Update script reworked**: Maven's `<latest>` reflects whatever was published most recently, which for mill includes milestones (`-M1`) and per-commit dev builds; the script now filters `maven-metadata.xml` down to plain `X.Y.Z`, refreshes every platform's hash with rollback on partial failure, refuses downgrades, and supports the `commit` protocol.
- **Eval-time assert for the Java 17 floor**: the daemon mill starts is Java 17 bytecode; upstream's "every JVM from 11 onward" is about the JVMs a *build* may target, not the one mill runs on.
- Platform tables collapsed into one (suffix + hash per system, `meta.platforms` derived from it so they cannot drift); `meta.changelog` added; adds myself as maintainer.

Built on x86_64-linux; `mill --version` and a real project build exercised by hand, including under a hostile `JAVA_HOME=/nonexistent`; `nixpkgs-vet` passes. One of nine independent per-tool cleanups of the Scala toolchain.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/552787
base-commit: 0f7470c543b6660c8f9df31b59d44314d481a5c2
