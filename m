From: "quickdudley" <quickdudley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-functional-tests: test failure: local-overlay-store - nix-functional-tests:stale-file-handle
Date: Wed, 04 Mar 2026 03:24:13 +0000
Message-ID: <496466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/496466
X-GitHub-Login: quickdudley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

The derivation `nix-functional-tests` is failing to build during `nixos-rebuild switch --flake ...`

This causes failures in derivations named `nix`, `lazy-options.json`, `options.json`, `nixos-manual-html`, `nixos-configuration-reference-manpage`, `nixos-help`, and others.

### Steps to reproduce

Run `nixos-rebuild` using nixpkgs at commit `8c809a146a140c5c8806f13399592dbcb1bb5dc4`. Nothing in my configuration has changed since the last successful `nixos-rebuild` except the nixpkgs flake input. Several of the packages listed as depending on the failed derivation are ones that are not directly enabled in my config.

### Expected behaviour

The packages in question should build successfully.

### Screenshots

_No response_

### Relevant log output

```console
./stale-file-handle-inner.sh: test failed at:                                                                                                      
  main in ./stale-file-handle-inner.sh:40                                                                                                          
 Summary of Failures:                                                                                                                               
 201/201 local-overlay-store - nix-functional-tests:stale-file-handle        FAIL            1.45s   exit status 1
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.19.0, NixOS, 26.05 (Yarara), 26.05.20260213.a82ccc3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.94.0
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/jeremy/.config/nix/nix.conf:/nix/store/rh4zf44gppzng6y2xxiq1d3k8k0hd9jn-cinnamon-settings-daemon-6.6.3/etc/xdg/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/jeremy/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/jeremy/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/jeremy/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/g50ix07jnnx47bvskvlsjv6b3s986ns3-lix-2.94.0/share`
 - channels(jeremy): `"home-manager-23.05.tar.gz"`
 - channels(root): `"my-config, nixpkgs-stable-23.11"`
 - nixpkgs: `/etc/current-nixpkgs`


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
GitHub: https://github.com/NixOS/nixpkgs/issues/496466
