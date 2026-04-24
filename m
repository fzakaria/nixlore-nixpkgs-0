From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] make-derivation: use attrset lookup for configurePlatforms flags
Date: Fri, 24 Apr 2026 17:32:42 +0000
Message-ID: <513126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513126
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Follow-up to #506793. Replace three separate platform flag bindings and the `elem`+`optional`+`++` chain with a single `configurePlatformFlagMap` attrset and `map`-based lookup.

- Single source of truth for name→flag mapping
- Respects user-specified `configurePlatforms` order
- Invalid platform names fail at eval time instead of being silently dropped

### Eval performance  😀

| metric | before | after | diff |
|---|---|---|---|
| envs.number | 28,244,142 | 28,243,546 | −596 (−0.002%) |
| nrFunctionCalls | 25,272,295 | 25,271,700 | −596 (−0.002%) |
| nrThunks | 39,049,160 | 39,048,697 | −462 (−0.001%) |
| list.concats | 2,286,693 | 2,286,528 | −165 (−0.007%) |
| nrAvoided | 35,645,368 | 35,644,494 | −874 (−0.002%) |
| gc.totalBytes | 3,626 MB | 3,626 MB | −9 KB |

The fast path (`configurePlatforms == defaultConfigurePlatforms`) still returns pre-computed `defaultConfigurePlatformsFlags`.

~35k rebuilds from flag reordering on packages with non-default `configurePlatforms`.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/513126
base-commit: d1a2e26d4452cf5f4b662c831b66cea0a01ff4b0
