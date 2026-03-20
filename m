From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nix-prefetch-darcs: print status to stderr; fetchdarcs: --no-cache in sandbox
Date: Fri, 20 Mar 2026 12:01:01 +0000
Message-ID: <501607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501607
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 • /dev/tty can’t be redirected & could be useful for debugging
 • Darcs will not be able to even reach the cache in the sandbox anyhow
 • also fix up 1 mismatching indentation
```console
$ result/bin/nix-prefetch-darcs https://darcs.toastal.in.th/pl-pretty | jq
Finished cloning.        
{
  "repository": "https://darcs.toastal.in.th/pl-pretty",
  "weak-hash": "57acac26c478f6c1b7e4a02ecc015df1c791c6dd",
  "context": "/nix/store/2025hvjcwbzfg31ij1h6lgspq28k7kq9-fetchdarcs-context.txt",
  "date": "2026-01-30T18:02:27Z",
  "path": "/nix/store/xx66jdkb0a9hrb8brnrps7kfqbz3dali-fetchdarcs",
  "sha256": "1cjhmpv02n7w0cnhc82kbi4slblj0hfjvazzdkz75m5rm0z2962f",
  "hash": "sha256-TpgkPqi51HL+bP+rLR0Eki6qSVxTIAYtA/xYAfatULI="
}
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
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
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

[^1]

[^1]: Please consider [giving up MS GitHub](https://sfconservancy.org/GiveUpGitHub/) or offering a non-proprietary, non-US-corporate-controlled mirror for this free software project. I wish to delete this Microsoft account in the future, but I need more projects like this to support alternative methods to send patches & contribute.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/501607
base-commit: 4e5dce42b48cb560bfc4dc55a243ee5ab0dbd719
