From: "agilesteel" <agilesteel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/10] metals: fix env leaks, add update script, tests, misc cleanups
Date: Fri, 14 Aug 2026 21:07:55 +0000
Message-ID: <552786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552786
X-GitHub-Login: agilesteel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cleans up the metals package and gives it tests, an update script, and predictable JVM handling:

- **Dead coursier resolvers dropped** from the deps fetch (bintray is long gone) — hash-neutral, verified.
- **`deps` and `extraJavaOpts` no longer leak into the builder as environment variables**: `deps` moves under `passthru` (same attribute path for consumers), and `extraJavaOpts` becomes a package argument with the same default, so `metals.override { extraJavaOpts = "-Xmx4g"; }` keeps working — verified both wrappers pick it up.
- **Both wrappers export `PATH` and `JAVA_HOME`** for the packaged jre, so the JDK metals spawns for builds is the one the derivation was given, not whatever the environment happens to contain.
- **Eval-time assert for the Java 17 floor** (metals itself is class-file 61) with a clear message instead of a runtime `UnsupportedClassVersionError`.
- **Install check runs both wrappers** — `metals --version` and `metals-mcp --version`. `testers.testVersion` only ever reaches `meta.mainProgram`, so without this `metals-mcp` would never be exercised. (`metals --version` contacts Maven Central for its supported-Scala listing but tolerates being offline — version still prints, exit 0 — which is what makes it sandbox-safe.)
- `passthru.tests.version`, `runHook` calls in installPhase, meta gains changelog/sourceProvenance, `platforms` follows the jre; adds myself as maintainer.

Built with `passthru.tests` on x86_64-linux; both binaries exercised by hand, including under a hostile `JAVA_HOME=/nonexistent`; `nixpkgs-vet` passes. One of nine independent per-tool cleanups of the Scala toolchain.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/552786
base-commit: fe3315bc460b16b01630c6451569cf5053b9e2cd
