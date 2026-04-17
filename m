From: "xhalo32" <xhalo32@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: leanPackages.mathlib
Date: Fri, 17 Apr 2026 16:26:08 +0000
Message-ID: <510957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/510957
X-GitHub-Login: xhalo32
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

`leanPackages.mathlib` evaluates and builds fine, however on Hydra it hits the output limit.

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/325315749

### Relevant log output

```console
The build itself succeeds, so there is no relevant log output. The status of the Hydra job is "Output limit exceeded".
```

### Additional context

The current state of mathlib is that it takes 8.7G of space in /nix/store.

What's strange is that a non-nix-based lean project with the same mathlib version (4.29.0) is much smaller in size, around 6.6G.

The difference between these two is partly explained by the presence of `.setup.json` files in the nixpkgs build of mathlib:

```
$ find -name '*.setup.json' -print0 | du -ch --files0-from=- | tail -n1
2.8G	total
```

In the non-nix project, there is only 24K's worth of `.setup.json` files in `.lake/packages/mathlib`.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.18, NixOS, 26.05 (Yarara), 26.05pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.6`
 - nixpkgs: `/nix/store/anvdcc2arw7kqrvwnidvhw6ypkkvws68-source`

### Notify maintainers

@nadja-y 
@RaitoBezarius 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/510957
