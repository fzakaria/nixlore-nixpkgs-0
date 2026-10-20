From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] buildRubyGem: set meta.license from the gemspec licenses
Date: Tue, 20 Oct 2026 20:47:50 +0000
Message-ID: <576545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576545
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ruby gems from `bundlerEnv` have no `meta.license`. Thus tools that make a software bill of materials (SBOM) or a license report from a closure cannot find the license of a gem.

This PR has two commits:

- `buildRubyGem`: a new `licenses` argument takes the license names from the gemspec. The names that are SPDX identifiers become `meta.license`. A name with spaces, such as "Apache 2.0", is tried with dashes. A name that does not match, such as "BSD", is ignored, because nixpkgs considers an unknown license to be unfree. A `meta.license` from the package or from `gemConfig` overrides these licenses. `licenses` is not given to the derivation, thus no derivation changes.
- `bundix`: a patch from nix-community/bundix#124 writes the `licenses` of the gemspec to `gemset.nix`. The bundix repository has not merged a change since 2023, thus the patch is in nixpkgs. The patch reads the licenses from the `.gem` file that bundix downloads to calculate the hash, thus a new gem does not cause an additional download.

The gemsets in nixpkgs get `licenses` when they are generated again. This PR does not change them.

A gemspec with more than one license usually means a choice between them, for example `["Ruby", "BSD-2-Clause"]`. `meta.license` as a list does not tell if all licenses apply or one of them.

## Tests

- No gemset in nixpkgs has `licenses` now. The `drvPath` of `mastodon` and `jekyll` did not change.
- I ran the patched `bundix` from this PR on the `Gemfile.lock` of `mastodon` 4.7.3, from the `gemset.nix` in nixpkgs. When I remove the `licenses`, the output is the same as the `gemset.nix` in nixpkgs. 343 of the 344 gems got `licenses`. The gem without `licenses`, `webpush`, is from git.
- With that `gemset.nix`, the `drvPath` of `mastodon` did not change, `mastodon` evaluates without `allowUnfree`, and 336 of the 344 gems have a `meta.license`. The other gems have no license in the gemspec, a license that is not an SPDX identifier (`brakeman`, `sysexits`, `unf`), or are from git (`webpush`).
- The bundix PR has unit tests for the new code.

I used this expression to count the licenses:

```nix
{ nixpkgs, gemset }:
let
  pkgs = import nixpkgs { config = { }; overlays = [ ]; };
  inherit (pkgs) lib;
  m = pkgs.mastodon.override { inherit gemset; };
  env = lib.findFirst (p: p ? gems) null (m.buildInputs ++ m.propagatedBuildInputs ++ m.nativeBuildInputs);
  gems = lib.filterAttrs (_: g: g ? meta) env.gems;
in
{
  drv = m.drvPath;
  count = lib.length (lib.attrNames gems);
  unfree = lib.attrNames (lib.filterAttrs (_: g: g.meta.unfree or false) gems);
  noLicense = lib.attrNames (lib.filterAttrs (_: g: !(g.meta ? license)) gems);
}
```

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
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

Assisted-by: Claude:claude-opus-5-5

https://claude.ai/code/session_017suXJrdCohj4k1zNZaRkEg

---
GitHub: https://github.com/NixOS/nixpkgs/pull/576545
base-commit: c716f3e1f5d2ead2ce090c03c20405cef5c0e2e7
