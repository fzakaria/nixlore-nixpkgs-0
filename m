From: "alois31" <alois31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3: splices do not compose correctly
Date: Sun, 04 Jan 2026 10:47:53 +0000
Message-ID: <476822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476822
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

When using multiple of `pythonOnBuildForBuild`, `pythonOnBuildForHost`, `pythonOnBuildForTarget`, `pythonOnHostForHost`, `pythonOnTargetForTarget` in sequence, they do not compose as expected.

### Steps to reproduce

Run `nix repl --expr 'import ./. { localSystem = "x86_64-linux"; crossSystem = "aarch64-linux"; }'` in a current nixpkgs unstable. Try to compose the python splices:

```
nix-repl> buildPackages.python3.pythonOnBuildForHost.pythonOnTargetForTarget
«derivation /nix/store/7a8v3c2rwa5k503d71yl8xpnal0b9wam-python3-aarch64-unknown-linux-gnu-3.13.11.drv»

nix-repl> buildPackages.python3.pythonOnTargetForTarget
«derivation /nix/store/7a8v3c2rwa5k503d71yl8xpnal0b9wam-python3-aarch64-unknown-linux-gnu-3.13.11.drv»

nix-repl> buildPackages.buildPackages.python3.pythonOnTargetForTarget        
«derivation /nix/store/2s2zik6gyc4s3pf1nm7lbfii8699dsab-python3-3.13.11.drv»
``` 

Observe that the composition doesn't work: the first line gives the same result as the second line.

### Expected behaviour

Composition works: the first line gives the same result as the third line.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

Due to their usage in splicing (https://github.com/NixOS/nixpkgs/blob/82f1d9b73ebf70ad9e141f56a8099e0c854160a5/pkgs/development/interpreters/python/passthrufun.nix#L71-L77), the incorrect composition of Python splices will cause `setuptools-rust` to receive the wrong `pythonOnTargetForTarget` (https://github.com/NixOS/nixpkgs/blob/a1b83f926c8eaed7b2992e214692fe0b0718ac9b/pkgs/development/python-modules/setuptools-rust/default.nix#L57), breaking builds of dependents such as `buildPackages.python3Packages.bcrypt` and in turn the cross-compiled `lix`.

Another Python splicing issue is known (https://github.com/NixOS/nixpkgs/issues/211340) but I believe this one is a separate bug.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.2, NixOS, 26.05 (Yarara), 26.05pre921484.fb7944c166a3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.95.0
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: [elided]
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/icvwjyw1hk7wjn4w4gr9ap1whnrrrvxh-lix-2.95.0-pre-d387c9113c73/share`
 - nixpkgs: `/nix/store/59b0b5ajzxqh7b9dhq2bi4s79kgg7hxz-nixpkgs`

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/476822
