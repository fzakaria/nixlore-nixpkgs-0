From: "roman-16" <roman-16@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] proton-cli: 2.2.3 -> 2.5.0
Date: Sun, 16 Aug 2026 22:13:19 +0000
Message-ID: <553457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553457
X-GitHub-Login: roman-16
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The command this package installs is now `proton`. `proton-cli` stays as a
second name beside it, so nothing already typed or scripted stops working;
upstream puts both names on `PATH` through every install channel, and here
that is a symlink in `$out/bin`.

The package keeps its own name: `pkgs.proton-cli` is still what you install.

Three attributes follow from that:

- `subPackages` — `main` moved to `cmd/proton` upstream, so `[ "." ]` builds
  nothing.
- `mainProgram` — `versionCheckHook` resolves the binary through it, and it is
  what `nix run nixpkgs#proton-cli` executes.
- `postInstall` — completions for both names. bash and fish autoload by
  filename so each needs a file of its own; the generated zsh script already
  declares `#compdef proton proton-cli`, so one file covers both there.

The second commit is independent of the bump. `postInstall` generates the
completions by running the binary that was just built, which the build machine
cannot do when it is not the host platform. stdenv already disables
`doInstallCheck` on exactly that condition (`canExecuteHostOnBuild`), so this
applies the same predicate where it was missing. Natively it is a no-op: the
derivation is byte-identical and the store path does not change.

Changelog: https://github.com/roman-16/proton-cli/releases/tag/v2.4.1

Not flagged as a breaking package update, since the previous command name
keeps working and no existing configuration needs changing.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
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
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---

Disclosure per the automation/AI policy: this pull request summary and the
changes it describes were produced with the assistance of
pi 0.84.2 (Anthropic claude-opus-5). Both commits carry `Assisted-by:`
trailers, and I have reviewed the diff before submission.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/553457
base-commit: bf91c6f65eeb2590861921afd6ad676fac8995ba
