From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] splice: replace listToAttrs+map with mapAttrs
Date: Sat, 04 Apr 2026 11:59:49 +0000
Message-ID: <506588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506588
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Disclaimer: I used an LLM agent to drive this discovery**

Replace `listToAttrs (map merge (attrNames mash))` with `builtins.mapAttrs merge mash` in splice.

`listToAttrs` forces every list element to extract `.name`, calling `merge` eagerly for the entire union of attribute names (~60k). `mapAttrs` already knows the keys; the lambda is only invoked when a key is selected, letting the 99.7% unforced ones stay as untouched thunks.

**NIX_SHOW_STATS delta on `pkgsCross.aarch64-multiplatform.hello.drvPath`:**

| Stat | Before | After | Delta |
|---|---|---|---|
| nrFunctionCalls | 567,512 | 507,404 | -60,108 (-10.6%) |
| nrThunks | 613,138 | 552,356 | -60,782 (-9.9%) |
| sets.number | 158,787 | 98,339 | -60,448 (-38.1%) |
| list.elements | 295,085 | 174,189 | -120,896 (-41.0%) |
| gc.totalBytes | 117.5M | 111.7M | -5.8M (-4.9%) |

Repro
```bash
NIX_SHOW_STATS=1 nix-instantiate --eval \
  -E '(import ./. {}).pkgsCross.aarch64-multiplatform.hello.drvPath' \
  2>stats.json >/dev/null
jq . stats.json
```
## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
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

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/506588
base-commit: c931e22f0e0f26ac7331a70e0bd02b7d78e05be5
