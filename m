From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/14] fetchFromGitHub: pass `owner`, `repo`, `rev`, `tag` to `mkDerivation` and make `rev` and `tag` overridable with `<pkg>.overrideAttrs`
Date: Wed, 29 Oct 2025 15:30:43 +0000
Message-ID: <456751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456751
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR adds the `derivationArgs` argument to fetchers like `fetchurl`, `fetchzip`, and `fetchgit` for derived fetchers to pass down default arguments to `stdenvNoCC.mkDerivation`.

Contrasting to previous works to preserve those attributes after `<pkg>.overrideAttrs` using `passtru`, this PR passes them directly down `stdenv.mkDerivation` and make them overridable as, e.g., `tag` instead of `passthru.tag`. Even with a larger diff, it could better address #444503 and #370418 from the overriding perspective.

This PR surpasses:
- #294329
- #370432
- #455637

Detail:
- `fetchurl`, `fetchzip`, and `fetchgit`: Add argument `derivationArgs`
  It takes derivationArgs from extended build helpers and pass them all the way down `stdenvNoCC.mkDerivation`.
  Their precedence are lower than any other arguments specified by the current build helper or by the user.
- `fetchzip`: Pass arguments `extension` and `stripRoot` down `mkDerivation` via `derivationArgs`, and make them overridable with `<pkg>.overrideAttrs`.
- `fetchgit`: Make `tag` and `rev` overridable with `<pkg>.overrideAttrs` as `tag` and `revCustom`.
  - Pass `tag` directly to `mkDerivation` instead of via `passthru.tag`.
  - Pass `rev` to `mkDerivation` as `revCustom` (since `revWithHash` has been passed as `rev`).
  - Make other arguments observe the `tag` and `revCustom` overridden via `<pkg>.overrideAttrs`, i.e., `finalAttrs.tag` and `finalAttrs.revCustom`.
- `fetchgit`: Abstract, simplify, and expose `getRevWithHash`
  - Abstract the `revWithTag` construction as `getRevWithHash`.
  - Simplify the conditional expression. The number of branch condition stays the same when either one of `tag` and `rev` is specified, and only increase when both unspecified (which is a rare edge-case).
  - Expose the helper function `getRevWithTag` as `fetchgit.getRevWithTag` so that other fetchers can form this value the same way.
- Fix how `fetchFromGitHub` handle its `owner`, `repo`, `rev`, `tag`, and `meta` arguments, making them equally overridable whether the backend fetcher is `fetchzip` or `fetchgit`.
  - Pass `meta` properly via `fetcherArgs`.
  - Add `finalAttrs` to `fetcherArgs` to utilize `fetchurl` and `fetchgit`'s fixed-point arguments support, as a workaround before `fetchFromGitHub` itself are reconstructed with `lib.extendMkDerivation`.
  - Pass `owner` and `repo` to `mkDerivation` via `derivationArgs`. We can start fixing their overriding after `lib.extendMkDerivation` reconstruction.
  - Make `tag` and `rev` pass the same way as `fetchzip` does when using the `fetchzip` backend, with the help of `derivationArgs`:
    ```nix
    finalAttrs:
    let
      revWithTag = finalAttrs.rev;
    in
    {
      derivationArgs = {
        inherit tag;
        revCustom = rev;
        rev = fetchgit.getRevWithTag {
          inherit (finalAttrs) tag;
          rev = finalAttrs.revCustom;
        };
      };
      # Other fetcher arguments using `revWithTag`
    }
    ```
- Move `name` specification temporarily down the `fetcherArg` so as to reference from `finalAttrs`. We can move it back during reconstruction with `lib.extendMkDerivation`.
- Pass `githubBase` with `derivationArgs` to prevent rebuilds when we make it overridable in the future.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [x] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/456751
base-commit: 4bd5adc296a4d1ceeb1a2d443eff8ff781628bc5
