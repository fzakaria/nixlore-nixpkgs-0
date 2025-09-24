From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: chromium: no way to apply local patches
Date: Wed, 24 Sep 2025 05:54:23 +0000
Message-ID: <445717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445717
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

I would like to apply a local 2-liner patch like https://issues.chromium.org/issues/446395287#comment3 to `chromium.browser` derivation.

For simple cases packages can be slightly patched with an overlay like:

```
final: prev: {
  perf = prev.perf.overrideAttrs (oa: {
    patches = (oa.patches or [ ]) ++ [
      ./0001-perf-unwind-libdw-skip-non-regular-files.patch
    ];

    dontStrip = true;
    env.NIX_CFLAGS_COMPILE = "-ggdb3";
  });
}
```

But I don't see how something similar could be done for `chromium` or `chromium.browser`.

### Steps to reproduce

.

### Expected behaviour

.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.7, NixOS, 25.11 (Xantusia), 25.11.20250923.bd8736b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+1`
 - channels(root): `""`
 - channels(slyfox): `""`
 - nixpkgs: `/nix/store/lirqb7g2jvlb5ncrhgfy4b3fkmhc34w9-source`
```

### Notify maintainers

@networkException @emilylange 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/445717
