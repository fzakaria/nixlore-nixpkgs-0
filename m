From: "jleeuwes" <jleeuwes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Documentation: nixos/modules/misc/nixpkgs.nix options with wrong defaultText
Date: Wed, 10 Sep 2025 19:21:44 +0000
Message-ID: <441860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/441860
X-GitHub-Login: jleeuwes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the problem

According to the documentation, the default for configuration options `nixpkgs.localSystem` and `nixpkgs.hostPlatform` is:

```
(import "${nixos}/../lib").lib.systems.examples.aarch64-multiplatform
```

That seems wrong. `aarch64-multiplatform` does not occur anywhere in `nixpkgs.nix` except in the `defaultText` of these two options.

I'm not sure what the correct `defaultText` would be. The `hostPlatform` option has no declared `default` in `nixpkgs.nix`. The `localSystem` option does have a declared `default` of `{ inherit (cfg) system; }`. Both options are used in a complex interplay of the different platform/system options which is not easily captured in a `defaultText`.

Maybe just remove these `defaultText`s?

### Proposed solution

```markdown

```

### Notify maintainers

I couldn't find who the maintainers of this module are but the top two contributors are @roberth and @edolstra 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this request is not already implemented in the latest [NixOS](https://nixos.org/manual/nixos/unstable/) or [Nixpkgs](https://nixos.org/manual/nixpkgs/unstable/) manuals.
- [x] I assert that this is not a [duplicate of an existing documentation issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+label%3A%229.needs%3A+documentation%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/441860
