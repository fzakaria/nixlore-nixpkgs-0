From: "ruro" <ruro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: stdenv.mkDerivation: refine `warnForBadVersionOverride` criteria
Date: Wed, 13 Aug 2025 14:07:12 +0000
Message-ID: <433409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/433409
X-GitHub-Login: ruro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

PR #406535 (also, see #411760) introduced a new helpful warning that tries to automatically detect cases, where the user tried to override the `version` of the derivation without also overriding `src`:

```
somepackage-1.0.0 was overridden with `version` but not `src` at /nix/store/.../overlay.nix:XX:YY.

This is most likely not what you want. In order to properly change the version of a package, override
both the `version` and `src` attributes:

hello.overrideAttrs (oldAttrs: rec {
  version = "1.0.0";
  src = pkgs.fetchurl {
    url = "mirror://gnu/hello/hello-${version}.tar.gz";
    hash = "...";
  };
})

(To silence this warning, set `__intentionallyOverridingVersion = true` in your `overrideAttrs` call.)
```

Unfortunately, the current implementation has a couple of edge cases that cause false positive warnings. Here is the current logic for when this warning is shown:
https://github.com/NixOS/nixpkgs/blob/bcf94dd3f07189b7475d823c8d67d08b58289905/pkgs/stdenv/generic/make-derivation.nix#L97-L105

In particular, I can see 2 issues with this logic.

1) Wrapper derivations often set `dontUnpack = true` and don't provide any `src`.
   In that case, asking the user to overwrite `src` doesn't make sense.

2) Derivations that define multiple sources via `srcs`.

I think that this logic could be improved by changing
```nix
   && !(thisOverlay ? src) 
```
to something along the lines of
```nix
   && !(
    # If the original derivation defined src/srcs then any overlay
    # that overrides the version must also override src/srcs
    (prev ? src -> thisOverlay ? src)
    && (prev ? srcs -> thisOverlay ? srcs)
  )
```

Thoughts?

### Steps to reproduce

Apply `overrideAttrs` that changes `version` to a derivation that doesn't itself declare an `src` or declares `srcs` instead. Observe the spurious warning.

### Expected behaviour

No warnings should be emitted in those cases.

### Notify maintainers

@roberth @winterqt @Ericson2314 @NixOS/stdenv

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/433409
