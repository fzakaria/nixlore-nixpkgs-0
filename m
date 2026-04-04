From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] texlive.withPackages: use new buildEnv (finalAttrs: ...), init texliveFullWithDocs
Date: Sat, 04 Apr 2026 18:35:43 +0000
Message-ID: <506700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506700
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Leverage the new fixed-point style `buildEnv` to allow sensible overrides like:
```nix
texliveSmall.overrideAttrs { withDocs = true; }
```
This supercedes #497867, #247364, #312945. Massive thanks to @ShamrockLee for upgrading `buildEnv`, this wouldn't be possible otherwise.

I split the core change into two commits:
- the first one switches to `finalAttrs` without changing evaluation, to make testing trivial; however, one would have to run `texliveSmall.overrideAttrs (prev: { passthru = prev.passthru // { withDocs = true; }; }` to get the documentation packages
- the second one moves `withDocs`, `withSources` to normal derivation attributes (outside of `passthru`), which changes the evaluation, but gives you the much more ergonomic `texliveSmall.overrideAttrs { withDocs = true; }`

It took me a few tries not to break `__overrideTeXConfig`, but the theory is that it should evaluate the same as before, modulo the `withDocs` attribute.

I removed `__overrideTeXConfig` from the documentation.

PS: unfortunately build-tex-env.nix requires reformatting. Please look at non-whitespace changes only.

**EDIT:** this also enables `strictDeps`.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] x86_64-darwin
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
- [X] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/506700
base-commit: 5ff9a3cba7e1cd53fac11ef8074176c3c8fff17f
