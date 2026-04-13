From: "blokyk" <blokyk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lib.modules: import attrsets with `.outPath` as paths
Date: Mon, 13 Apr 2026 22:05:56 +0000
Message-ID: <509749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509749
X-GitHub-Login: blokyk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The nix language treats sets with an `outPath` member _almost_ completely as if they were actual strings/paths, including:
  - concatenation: `{ outPath = "foo"; } + "/hello"` = `foo/hello`
  - interpolation & toString: `"${{ outPath = "foo"; }}"` = `foo` and `toString { outPath = "foo"; }` = `foo`
  - import: `import { outPath = "./foo"; }` = `import "./foo"`

However, they are not _actually_ a path (according to `isPath`) and are very much attrsets (according to `isAttrs`). Since the module system, when encountering a value in `imports`, only checks for `isAttrs`, anything with `outPath` is treated as a raw module value, which is basically never what was intended.

A practical situation where this might happen is when importing from a derivation, like a pin from npins. Currently, this is not directly possible:
```nix
{ ... }:
let pins = import ./npins {}; in {
  imports = [
    # error: will be treated as a raw config, thus generating complaints
    #        about non-existent options and other misleading stuff
    pins.some-module
  ];
}
```

Instead, a user has to do one of the following:

```nix
  imports = [
    pins.some-module.outPath
    "${pins.some-module}"
    (toString pins.some-module)
    (pins.some-module + "/")
  ];
```

This PR fixes that by treating attrsets with `outPath` as if they were normal paths.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [x] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/509749
base-commit: 34aaa06717fc97918aae07c65564308f42bc9f8f
