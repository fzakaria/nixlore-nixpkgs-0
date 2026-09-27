From: "georgyo" <georgyo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/14] ocamlPackages.buildDunePackage: split dev output by default
Date: Sun, 27 Sep 2026 07:22:33 +0000
Message-ID: <567354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567354
X-GitHub-Login: georgyo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`buildDunePackage` now builds packages with `out` and `dev` outputs by default. The OCaml libraries, and the dependencies they propagate, go into `dev`. `out` keeps only executables, man pages and documentation. Build-time-only OCaml dependencies then drop out of the runtime closure of tools, e.g. the closure of `patdiff` shrinks from 1.6 GiB to 63.4 MiB.

`dev` is selected automatically when a package is used as a build input, and it propagates `out`, so executables stay available to dependents.

Changes:

- `buildDunePackage`:
  - pass `--bindir`/`--mandir`/`--docdir` based on `outputBin`/`outputMan`/`outputDoc` (`--bindir` needs dune ≥ 3)
  - default `outputs = [ "out" "dev" ]` and install libraries into `${!outputDev}/lib/ocaml/<version>/site-lib`. Packages that set `outputs` themselves or override `installPhase` don't change.
- Consumers that hardcoded `${pkg}/lib/ocaml` now use the `dev` output: menhir, ocsigen_server, coq.withPackages, coq-kernel, frama-c, hol_light. camomile uses `$OCAMLFIND_DESTDIR`.
- Packages whose executables load their own library at runtime keep a single output, because splitting them would create a reference cycle: utop, rtop, ocsigen_server, melange, why3find.
- Documented in the OCaml section of the manual, plus a release note for 26.11, since out-of-tree code that refers to `${ocamlPackages.foo}/lib/ocaml` must switch to `lib.getDev`.

Targets `staging` because this rebuilds every OCaml package.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [x] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].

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

🤖 Generated with [Claude Code](https://claude.com/claude-code)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/567354
base-commit: 1036995706fc4d204b9fc3cd1bc21733964fd22f
