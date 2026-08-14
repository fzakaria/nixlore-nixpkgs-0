From: "agilesteel" <agilesteel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] coursier: fix update script, restrict platforms, misc cleanup
Date: Fri, 14 Aug 2026 21:06:32 +0000
Message-ID: <552784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552784
X-GitHub-Login: agilesteel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The headline fix is the update script: the old one sorted tags without filtering, so its next run would have proposed the milestone **v2.1.25-M26** as an update to 2.1.24. The reworked script keeps only plain `X.Y.Z` tags, refuses downgrades, and supports the `commit` updateScript protocol.

Also:

- `meta.platforms` was the 79-entry default; coursier is a shell script wrapping a java launcher, so it now follows `jre.meta.platforms`.
- The wrapper sets `JAVA_HOME` to the packaged jre so `override { jre = ...; }` governs what actually runs; coursier's own JVM management (`cs java --jvm ...`, `cs java-home`) still works as the escape hatch — verified.
- meta gains `changelog` and `sourceProvenance`; adds myself as maintainer.

Built on x86_64-linux; `cs version` / `cs java-home` / `cs fetch` exercised by hand, including under a hostile `JAVA_HOME=/nonexistent` and on Java 8 (coursier deliberately has no Java-version floor — it runs on the shell's own JDK, which is its job); `nixpkgs-vet` passes. One of nine independent per-tool cleanups of the Scala toolchain.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/552784
base-commit: 0f7470c543b6660c8f9df31b59d44314d481a5c2
