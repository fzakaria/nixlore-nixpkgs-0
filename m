From: "agilesteel" <agilesteel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] bloop: fix completions and jre-less wrapper, add update script
Date: Fri, 14 Aug 2026 21:05:55 +0000
Message-ID: <552782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552782
X-GitHub-Login: agilesteel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes two real defects in the bloop package and adds the machinery to keep them fixed:

- **The fish completions had been stale since 2023**: the fetch was pinned to an old release's hash, so every bloop bump kept shipping the old file. Sources now live in a single `sources.json` (version, per-platform binaries, completions), and the new update script refreshes every hash in it — completions included — so this class of bug cannot recur. It also drops the `x86_64-darwin` asset, which upstream stopped shipping.
- **The wrapper referenced no jre at all**: `propagatedBuildInputs` put one in the closure but on nobody's PATH, so the CLI found a `java` for its build server only if the user happened to have one, and `override { jre = ...; }` changed nothing at run time. The wrapper now carries `PATH` and `JAVA_HOME`. Note the propagation is dropped with it, so bloop no longer pushes a `java` onto dependents' PATHs (`nix-shell -p bloop` included) — add a jre alongside if you relied on that.

Also: `passthru.tests` covering `--help` (the build server itself needs Maven Central, so `--version` cannot run sandboxed) and syntax-checking all three installed completions; an update script with downgrade refusal and the `commit` protocol; an eval-time assert for the documented Java 17 floor; `meta.platforms` derived from the assets table so the two cannot drift.

Built with all `passthru.tests` on x86_64-linux; `bloop --version`/`bloop about` exercised by hand against a real build server (correctly reports the overridden JVM, still works with a hostile `JAVA_HOME=/nonexistent`); `nixpkgs-vet` passes. One of nine independent per-tool cleanups of the Scala toolchain.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/552782
base-commit: fe3315bc460b16b01630c6451569cf5053b9e2cd
