From: "agilesteel" <agilesteel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/10] ammonite: fix jre handling, rework update script, misc cleanup
Date: Fri, 14 Aug 2026 21:04:32 +0000
Message-ID: <552781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552781
X-GitHub-Login: agilesteel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes three real defects in the ammonite package and modernizes the rest:

- **`ammonite.override { jre = ...; }` was silently ineffective** in any shell with `JAVA_HOME` set: the launcher has two `JAVACMD=` branches and only the default one was patched, so the `$JAVA_HOME/bin/java` branch always won. Both branches are pinned now, with a guard that fails the build if the substitution ever stops matching (sed is silent on non-match, which is how this went unnoticed).
- **The launcher had no shebang** — upstream ships a `.bat`/`.sh` polyglot with no interpreter line, so `execve` returned ENOEXEC to any caller that is not a shell. It gets one unconditionally now.
- **The `disableRemoteLogging` argument was inert**: its sed matched a main class the 3.x launcher no longer uses, and upstream removed remote logging entirely. Passing `false` also skipped the shebang insertion. The argument is dropped; nothing in-tree passes it.

Also: the update script now refreshes *all* variants from one table (it used to skip `ammonite_3_3`, which is what `ammonite` points at), refuses downgrades, and supports the `commit` protocol; the packaged jre is exported to child processes (`JAVA_HOME`/`PATH`); an eval-time assert enforces the Java 11 floor with a clear message instead of a runtime `UnsupportedClassVersionError`; meta gains changelog/sourceProvenance, `platforms` follows the jre, and each variant's description names its Scala version.

Built with `amm` exercised by hand on x86_64-linux (`amm -c 'println(21*2)'`, including with a hostile `JAVA_HOME=/nonexistent`); the install check runs the REPL; `nixpkgs-vet` passes. One of nine independent per-tool cleanups of the Scala toolchain.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/552781
base-commit: fcfcb7794d3c41b15c14f9d8fb8bcd6ba667129d
