From: "riz0id" <riz0id@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `-fobject-determinism` is enabled by default in the generic Haskell package builder
Date: Wed, 06 May 2026 21:28:23 +0000
Message-ID: <517443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/517443
X-GitHub-Login: riz0id
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

CC @jmcardon The pull request https://github.com/NixOS/nixpkgs/pull/481942 enabled `--ghc-option=-fobject-determinism` by default in the builder for Haskell packages. If you read the [version notes for the `-fobject-determinism` flag in GHC `9.12.1` you'll note that this flag is _experimental_](https://downloads.haskell.org/ghc/9.12.2/docs/users_guide/9.12.1-notes.html). Not only that, but even as of the most recent GHC 9.14.2 the [flag is still disabled by default](https://downloads.haskell.org/ghc/latest/docs/users_guide/using-optimisation.html#ghc-flag-fobject-determinism). 

We should not pass in flags contradictory to Cabal defaults on behalf of the user, so this flag should be removed.

> It seems helpful to enable this option early, to give us a chance to catch any errors it may cause before GHC 9.12 becomes the default.

It is a GHC panic in 9.12.2 that occurs in the additional renaming pass that `-fobject-determinism` enables. I don't think we can fix this in nixpkgs..

### Steps to reproduce

Use `mkDerivation` from `haskellPackages`, see that `-fobject-determinism` flag is used by the builder.

### Expected behaviour

No `-fobject-determinism` flag is passed.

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
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels/nixos' does not exist, ignoring
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.63, NixOS, 26.05 (Yarara), 26.05pre-git`
 - multi-user?: `yes`
 - sandbox: `relaxed`
 - version: `nix-env (Lix, like Nix) 2.94.0-awake
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/jcardona/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/jcardona/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/jcardona/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/jcardona/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
```

### Notify maintainers

@NixOS/haskell 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/517443
