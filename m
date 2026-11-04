From: "nimakalantar" <nimakalantar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lean-engine: init at 0-unstable-2026-11-02
Date: Wed, 04 Nov 2026 00:31:19 +0000
Message-ID: <582928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582928
X-GitHub-Login: nimakalantar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds the [LEAN engine](https://github.com/QuantConnect/Lean) built from source,
so a backtest can run on the host instead of inside the `quantconnect/lean`
container image. The derivation publishes the Launcher, which is what the image
starts, and ships the repository's `Data` folder next to it.

Upstream does not tag releases any more, so this follows `master` and uses an
`0-unstable-` version.

Packaging notes:

- `python312` with pandas is wired in through `pythonnet`; `PYTHONNET_PYDLL`
  and `PYTHONPATH` point at it.
- The published `config.json` keeps the data folder and Python path of the
  repository layout, which point nowhere once installed; `postInstall` rewrites
  both to the installed locations.
- `-p:ErrorOnDuplicatePublishOutputFiles=false` is needed because
  `DownloaderDataProvider` and `Optimizer.Launcher` both ship a
  `config.example.json`.
- The patch disposes the GIL state that `PythonInitializer.Shutdown` acquires
  and never releases, which otherwise aborts the process after a Python
  backtest finishes with exit code 134.

Smoke tested: a Python algorithm backtest runs to completion and the launcher
exits cleanly.

`meta.platforms` is limited to `x86_64-linux`, so the NuGet lockfile only
covers that runtime.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy]: AI assistance disclosure is in the PR body and in the commit trailer.
- Built on platform:
  - [x] x86_64-linux
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

## Maintainer

- [x] I am a maintainer of the packages I'm adding or updating.

AI assistance: the derivation was drafted with `pi` (model `deepseek-v4.1-flash`)
and verified by building and testing it locally before submission.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage
[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

Depends on #582899, which adds the `nimakalantar` maintainer entry used by `meta.maintainers`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/582928
base-commit: aaa4df07e84903c57f264e5b39682ac0c2039d16
