From: "tioan" <tioan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.json-tricks: fix pandas 3 compatibility
Date: Sat, 21 Nov 2026 20:53:32 +0000
Message-ID: <591468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591468
X-GitHub-Login: tioan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

Since pandas 3, text columns use the `str` dtype by default. json-tricks 3.17.3 rebuilds the dtype with `numpy.dtype()` when loading, so `str` comes back as `object`. The values are correct, but `test_pandas_series` fails because `ds.equals(back)` now returns `False`.

The fix has already been merged upstream in mverleg/pyjson_tricks#113 (2026-07-31) but has not been released yet. The latest version is still 3.17.3. I reported it in mverleg/pyjson_tricks#116.

This PR fetches the patch with `fetchpatch2` and drops the test skip. As a side effect, `category`, `string`, `Int64`, `boolean` and timezone-aware datetimes can now be loaded as well.

Related to ZHF: #584347

## Test results

```
x86_64-linux    python313Packages.json-tricks, python314Packages.json-tricks    built (nixpkgs-review)
aarch64-darwin  python313Packages.json-tricks            102 passed
aarch64-darwin  python314Packages.json-tricks            102 passed
```

## Things done


- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---

AI disclosure: I used Claude Code for the analysis, the round-trip tests and the change. I checked myself: I read the patch and built it.

This description was written by me in German and machine-translated.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/591468
base-commit: f08165cc7ec25ad452e67b109de747a606e9bfca
