From: "nimakalantar" <nimakalantar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] python3Packages.{httpxthrottlecache,edgartools}: init at 0.7.0, 5.62.1
Date: Wed, 04 Nov 2026 00:01:47 +0000
Message-ID: <582900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582900
X-GitHub-Login: nimakalantar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds two packages as two commits, `httpxthrottlecache` first because
`edgartools` depends on `httpxthrottlecache[httpx]`:

- [httpxthrottlecache](https://github.com/paultiq/httpxthrottlecache), a
  caching and rate-limiting client wrapper for `httpx`, plus its `httpx`,
  `httpx2` and `primp` extras.
- [edgartools](https://github.com/dgunning/edgartools), a Python library for
  reading SEC EDGAR filings.

Both are fetched from the upstream repositories. Their test suites need live
network access (and `EDGAR_IDENTITY`), so neither runs in the sandbox; the
builds are covered by `pythonImportsCheck`. `certifi` is relaxed in `edgartools`
because upstream's floor is newer than the version in nixpkgs and is only used
through httpx's CA bundle.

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

AI assistance: the derivations were drafted with `pi` (model
`deepseek-v4.1-flash`) and verified by building them locally before submission.

Depends on #582899, which adds the `nimakalantar` maintainer entry used by
`meta.maintainers`.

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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/582900
base-commit: b14be9eee42b123ab10a15c1b8b03fcc116c189d
