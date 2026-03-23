From: "emenel" <emenel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/guix: enabling guix module causes error on rebuild
Date: Mon, 23 Mar 2026 19:39:42 +0000
Message-ID: <502785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/502785
X-GitHub-Login: emenel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Enabling the `guix` nixos module causes this error and prevents the system from building.

### Steps to reproduce

add guix to the system config: 

`services.guix.enable`



### Expected behaviour

the guix module will be installed

### Screenshots

_No response_

### Relevant log output

```console
error:
       … while calling the 'head' builtin
         at /nix/store/s7bvgynzfisna3jdq2cr4jx73xnhxs27-source/lib/attrsets.nix:1712:13:
         1711|           if length values == 1 || pred here (elemAt values 1) (head values) then
         1712|             head values
             |             ^
         1713|           else

       … while evaluating the attribute 'value'
         at /nix/store/s7bvgynzfisna3jdq2cr4jx73xnhxs27-source/lib/modules.nix:1159:7:
         1158|     // {
         1159|       value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |       ^
         1160|       inherit (res.defsFinal') highestPrio;

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: function 'anonymous lambda' called with unexpected argument 'static'
       at /nix/store/s7bvgynzfisna3jdq2cr4jx73xnhxs27-source/pkgs/development/libraries/zlib/default.nix:1:1:
            1| {
             | ^
            2|   lib,

       note: trace involved the following derivations:
       derivation 'guix-1.5.0'
       derivation 'guile-zlib-0.2.2'
```

### Additional context

this was working prior to a very recent update

### System metadata

fetching path input 'path:/nix/store/s7bvgynzfisna3jdq2cr4jx73xnhxs27-source'
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.19, NixOS, 26.05 (Yarara), 26.05.20260321.6c9a78c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.94.0
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux, x86_64-v4-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/emenel/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/emenel/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/emenel/.nix-profile/etc/xdg/nix/nix.conf:/home/emenel/.local/state/nix/profile/etc/xdg/nix/nix.conf:/home/emenel/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/emenel/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/mh58z81w3jic0pla0j4yh5sq7ydc2kvy-lix-2.94.0/share`
 - nixpkgs: `/nix/store/s7bvgynzfisna3jdq2cr4jx73xnhxs27-source`

### Notify maintainers

@cafkafk @hpfr
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/502785
