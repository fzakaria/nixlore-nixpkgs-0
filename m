From: "MangoIV" <MangoIV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/jitsi-meet: bogus behaviour for merging of whiteboard config option with non-secure domain
Date: Sat, 22 Nov 2025 21:28:52 +0000
Message-ID: <464104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/464104
X-GitHub-Login: MangoIV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

nixpkgs-unstable

### Describe the bug

This commit introduces secure domains: 
- https://github.com/NixOS/nixpkgs/commit/1f438f858fea2cb895c337ff22e5d9c199e31176

The behaviour for merging the `mkIf`s is wrong - if secure domains are *disabled*, it is not possible to *enable* whiteboard because the former takes precedence over the latter, to understand why, consider the following example:

```nix
:p lib.recursiveUpdate (lib.mkIf true {whiteboard.enable = true;}) (lib.mkIf false {foo = true;} )
{
  _type = "if";
  condition = false;
  content = {
    foo = true;
    whiteboard = { enable = true; };
  };
}
```

which evaluates to the empty attrset. 

A plausible fix would be to use `mkMerge [(mkIf ...) (mkIf ...)]` 

### Steps to reproduce

use `enableSecureDomain = false` and `excalidraw.enable = true` together in a jitsi-meet config. 

### Expected behaviour

these two options hsould be independent from each other 

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.6, NixOS, 25.11 (Xantusia), 25.11.20251031.a7fc11b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.3
System type: x86_64-linux
Additional system types: aarch64-linux, i686-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/mangoiv/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/mangoiv/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/mangoiv/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/mangoiv/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/jsm35mkk7kp6yd268rfwhp4f1bs0h397-lix-2.93.3/share`
 - nixpkgs: `/nix/store/7yzwp99zg2qsv3pwf3b4jariqxfid8n7-source`

### Notify maintainers

@novmar @ryantm @Lassulus @yayayayaka 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/464104
