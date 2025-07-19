From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] ci/eval: fail on asserts when generating attrpaths
Date: Sat, 19 Jul 2025 10:43:17 +0000
Message-ID: <426629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426629
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Work towards #397184.

TLDR of that issue: In the attrpaths generation step for Eval, we catch and ignore evaluation errors here:
https://github.com/NixOS/nixpkgs/blob/ab8897625aa037442f1b312763ca7165e514cdca/pkgs/top-level/release-attrpaths-superset.nix#L99-L107
We do this because a lot of asserts/throws are used to give feedback about invalid combinations of things for the current system, throw errors for non-accepted licenses etc. But that also means we silently ignore asserts/throws where they point at a real problem, for example when `mkDerivation` triggers an assert.

We can show these eval failures by turning on `enableWarnings` for `release-attrpaths-superset.nix`. This will give us:
- 48 attributes with warning for x86_64-linux
- 110 attributes with warning for aarch64-linux
- 6040 attributes with warning for x86_64-darwin
- 6041 attributes with warning for aarch64-darwin
- (5898 of these darwin warnings are about the linux kernels)

~~This PR fixes only the warnings for x86_64-linux, and then disables the `tryEval` logic *only on that platform*. Arguably this gives us a lot already, because most attributes are evaluated on x86_64-linux, too, and most real eval failures will surface this way. Eventually,~~ it would be good to get rid of all the warnings, though... :white_check_mark: 

We need to do the following things first:
- [x] Some `throw`s about removals are just made aliases, which they should have been anyway. #426639
- [x] Use `meta.broken` for some lua packages, instead of rolling their own `disabled` + `throw`. #426640
- [x] Fix an actual eval failure for `flutterPackages.beta` which tries to call `lib.last` on an empty list. #426641
- [x] Move certain license related check "behind" eval of meta. For these, the generic "unfree" error will now be thrown first, and CI will already filter them out because of that. This has a nice side-effect: These packages should also show up in the package search now, where they didn't before, because they'd fail evaluation. #426642
- [x] Move some top-level attributes to different versions of the underlying package set (ocaml, elixir), so that they build again. #426643
- [x] Move some "incompatibility asserts" behind a check on `config.allowAliases` as mentioned in https://github.com/NixOS/nixpkgs/issues/397184#issuecomment-3089535542. #426645

In here we also do:
- Avoid generating attrpaths for "variants", here `pkgsx86_64Darwin`, which doesn't eval on Linux.

## Things done

- Built `ci -A eval.attrpathsSuperset` on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] x86_64-darwin
  - [x] aarch64-darwin
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and others READMEs.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/426629
base-commit: c09ff76c5e4826582ce13796bbf4ad51084c92cd
