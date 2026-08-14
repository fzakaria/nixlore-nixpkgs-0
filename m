From: "agilesteel" <agilesteel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] scalafmt: rework update script, misc cleanups
Date: Fri, 14 Aug 2026 21:13:17 +0000
Message-ID: <552790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552790
X-GitHub-Login: agilesteel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Follow-up to the recently merged install-check fix: replaces `update.sh` with an `update.nix` built via `writeShellApplication`, so ShellCheck and a bash syntax check run at build time. The script reads the repo out of `meta.changelog`, validates version strings before splicing them into Nix expressions, refuses downgrades, restores `package.nix` if the dependency-hash discovery fails partway, and supports the `commit` updateScript protocol.

Also:

- `passthru.tests.version` via `testers.testVersion` on `finalAttrs.finalPackage`, so overrides are what actually get tested.
- meta gains `changelog` and `sourceProvenance`.
- `meta.platforms` follows `jre.meta.platforms` — scalafmt is a jar plus a launcher wrapper, so it runs wherever the jre does.

scalafmt deliberately gets no Java-version floor: verified it runs on Java 8. Built with `passthru.tests` on x86_64-linux; `scalafmt --version` and a real formatting run exercised by hand; `nixpkgs-vet` passes. One of nine independent per-tool cleanups of the Scala toolchain.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/552790
base-commit: c49ececa2ff3ebe6140beee2fd1a9a5489e17c7c
