From: "joaquingatica" <joaquingatica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] gulp-cli: init at 3.1.0
Date: Thu, 04 Jun 2026 20:30:08 +0000
Message-ID: <528117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528117
X-GitHub-Login: joaquingatica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds the [`gulp-cli`](https://github.com/gulpjs/gulp-cli) command-line interface for [gulp](https://github.com/gulpjs/gulp), the streaming build system, at the now latest version 3.1.0.

This package was previously available as `nodePackages.gulp-cli`, which was removed when the `nodePackages` set was deprecated. Re-introducing it as a standalone `buildNpmPackage` derivation under `pkgs/by-name/` so it remains installable as `pkgs.gulp-cli`.

Notes:
- Upstream does not commit `package-lock.json`, so one was generated locally via `npm install --package-lock-only` at the `v3.1.0` tag and committed alongside the derivation.
- The published `npm` tarball ships a prebuilt `gulp.1` manpage that is not present in the git source, so the `man`
  field and `files` entry are stripped via `jq` in `postPatch` to make `npm pack` work.
- `dontNpmPrune = true` because `npm prune` was also failing.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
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
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/528117
base-commit: 0a31136d18061a6b4bce178a1c67ea26312d5252
