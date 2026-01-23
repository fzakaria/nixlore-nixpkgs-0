From: "balthild" <balthild@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nodejs: cannot install together with corepack
Date: Fri, 23 Jan 2026 04:19:07 +0000
Message-ID: <482918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/482918
X-GitHub-Login: balthild
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Cannot install both `nodejs` and `corepack` at the same time.


### Steps to reproduce

For example, in home-manager config:

```nix
{ lib, pkgs, ... }:

{
  home.packages = with pkgs; [
    nodejs
    corepack
    # ...
  ];

  # ...
}
```

### Expected behaviour

The environment is built successfully.

### Screenshots

_No response_

### Relevant log output

```console
pkgs.buildEnv error: two given paths contain a conflicting subpath:
  `/nix/store/hb61h3hajfk6wbpr6knh263rih6q4wf0-corepack-0.34.4/bin/corepack' and
  `/nix/store/q446nk1273bnmphpd5pbw397qxj6x084-nodejs-24.12.0/bin/corepack'
hint: this may be caused by two different versions of the same package in buildEnv's `paths` parameter
hint: `pkgs.nix-diff` can be used to compare derivations
```

### Additional context

_No response_

### System metadata

```
fetching path input 'path:/nix/store/0fss98zylksrdnrqsws3ml39y5lwzvxj-source'
 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.6.0, macOS 15.6`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Lix, like Nix) 2.93.3
System type: aarch64-darwin
Additional system types: x86_64-darwin
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /Users/balthild/.config/nix/nix.conf:/Users/balthild/.nix-profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/balthild/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/98457fs34arnx4davas2zcsnb5lzcjsp-lix-2.93.3/share`
 - nixpkgs: `/nix/store/0fss98zylksrdnrqsws3ml39y5lwzvxj-source`
```

### Notify maintainers

@aduh95 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/482918
