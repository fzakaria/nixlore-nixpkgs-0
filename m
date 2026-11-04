From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] julia: fix GMP_jll and stdlib pkgimages on Darwin
Date: Wed, 04 Nov 2026 08:54:17 +0000
Message-ID: <583108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583108
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #557722.

Two darwin fixes for the source-built `julia`:

- **libgmp**: added a patch that rewrites `libgmp` paths to `@rpath`, which `deps/gmp.mk` neglects to do. This fixes commands like `using GMP_jll`. This is only patched on 1.12, since it's currently the only source-built Julia that builds on `aarch64-darwin`.
- **Stdlib**: `autoSignDarwinBinariesHook` re-signs every Mach-O in `$out`, which rewrites the shipped `share/julia/compiled` pkgimages and breaks the checksums stored in their `.ji` files. Julia then rejects them with "invalid checksum".

```shell
# succeeds (fails on master)
nix run .#julia_112 -- --project=@temp -e 'using Pkg; Pkg.add("GMP_jll"); using GMP_jll'

# succeeds (fails on master)
nix shell --impure --expr 'with import ./. { }; julia_112.withPackages [ "GMP_jll" ]' -c julia -e 'using GMP_jll'

# loads the bundled `.dylib` cache with no recompilation
JULIA_DEBUG=loading nix run .#julia_112 -- -e 'using Dates'
```

## Things done

- [X] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [X] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [X] aarch64-darwin
- Tested, as applicable:
  - [X] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/583108
base-commit: c9e1c5f1b197a28c6935b297a3b2772a9ff69c0b
