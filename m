From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Anki: Conflicting subpaths
Date: Sat, 30 Aug 2025 12:06:15 +0000
Message-ID: <438598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/438598
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

I get the following error, when I have both anki and a python env with lxml in home-manager packages:

```
building '/nix/store/cym5z3g1dpr7i1vwz2cgjs1p5sqrsvsh-home-manager-path.drv'...
pkgs.buildEnv error: two given paths contain a conflicting subpath:
  `/nix/store/q6jj3c165zd5my6z3g73ywmfnjlq2cfj-anki-25.07.5/lib/python3.13/site-packages/bs4/tests/test_lxml.py' and
  `/nix/store/v5nb4ckn34q22ksr8ii5261bdl20naf2-python3-3.13.6-env/lib/python3.13/site-packages/bs4/tests/test_lxml.py'
hint: this may be caused by two different versions of the same package in buildEnv's `paths` parameter
hint: `pkgs.nix-diff` can be used to compare derivations
```

I think it is related to https://github.com/NixOS/nixpkgs/pull/425219 , which was recently merged. 
I get that this is home-manager the is causing the issue, but it has not been an issue before the PR was merged, and maybe it should be handled here, I assume. 

I am uncertain how the previous version of Anki avoided this :) 

### Steps to reproduce

I have this in my HM configuration.

```nix
  home.packages = with pkgs; [
    anki

    (python3.withPackages (
      ps: with ps; [
        lxml
      ]
    ))
  ];
```

### Expected behaviour

No error

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata


 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.43, NixOS, 25.11 (Xantusia), 25.11pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.3
System type: x86_64-linux
Additional system types: aarch64-linux, i686-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/eyjhb/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/eyjhb/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/eyjhb/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/eyjhb/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/

### Notify maintainers

@euank 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/438598
