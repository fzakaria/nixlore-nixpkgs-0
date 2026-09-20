From: "dyegoaurelio" <dyegoaurelio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] haskellPackages: name the cross compiler by path
Date: Sun, 20 Sep 2026 14:15:56 +0000
Message-ID: <565246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565246
X-GitHub-Login: dyegoaurelio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found while trying to get nixfmt's static build working on darwin ([NixOS/nixfmt#411](https://github.com/NixOS/nixfmt/issues/411)).

The failure looked like a Template Haskell problem in a dependency, but digging a bit deeper, I realized that it wasn't the case:

`crossCabalFlags` passes `--with-ghc=${ghcCommand}`, a bare program name that
Cabal resolves through `PATH`. `ghcCommand` is `ghc` prefixed with
`ghc.targetPrefix`, which is empty whenever the build and host triples are
equal. `pkgsStatic` on darwin is exactly that case — the platforms differ only
in `isStatic`, both configs being `arm64-apple-darwin` — so the compiler we mean
to build with is called plain `ghc`, the same name `nativeGhc` installs.
`nativeGhc` is a `depsBuildBuild` dependency, used to compile `Setup.hs`, and
`stdenv` activates `depsBuildBuild` ahead of `nativeBuildInputs` when assembling
`PATH`. The bare name therefore selects it instead.

The consequence is that on darwin the whole static Haskell package set is built
by a compiler that is neither static nor the one the set advertises. The
Template Haskell failure below is only the first place that becomes visible.

## How it surfaces

`nativeGhc` is dynamic, so Cabal builds any component declaring `TemplateHaskell`
in the way the compiler itself was built, on top of the wanted ways, so such components get `-dynamic-too` and
then fail on `.dyn_hi` files a static-only package set never produces:
```
[1 of 7] Compiling Text.Pretty.Simple.Internal.Color ( ..., Color.o, Color.dyn_o )
src/Text/Pretty/Simple/Internal/Color.hs:31:1: error: [GHC-47808]
    Failed to load dynamic interface file for Prettyprinter.Render.Terminal:
      .../prettyprinter-ansi-terminal-static-.../Terminal.dyn_hi:
      withBinaryFile: does not exist (No such file or directory)
```
## Testing

Tested on my nixfmt fork to build static nixfmt on darwin without having to disable template haskell
https://github.com/dyegoaurelio/nixfmt/actions/runs/35509412564/job/106074596421

- `pkgsStatic.haskellPackages.pretty-simple`: fails before, builds after.
- `nixfmt` itself, a Template-Haskell-using executable depending on it: fails
  before, builds after, and the resulting binary runs.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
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

Assisted-by: Claude Code (claude-opus-5)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/565246
base-commit: 9545ff108f497063d3295af4e0fd207b2386f7cb
