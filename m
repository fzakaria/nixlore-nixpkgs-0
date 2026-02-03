From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/cockpit: plugins python versions collision
Date: Tue, 03 Feb 2026 15:42:24 +0000
Message-ID: <486590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/486590
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

When setting `plugins = [ pkgs.cockpit-zfs ];` in cockpit config, build fails with python versions conflicts.
However cockpit-zfs need python312 and cant be updated to python313 for now.

### Steps to reproduce

Add cockpit-zfs to cockpit plugins

### Expected behaviour

build success

### Screenshots

_No response_

### Relevant log output

```console
cockpit-plugins-env> pkgs.buildEnv error: two given paths contain a conflicting subpath:
cockpit-plugins-env>   `/nix/store/bwd7zn7h5lvwrwz55mx5av2x809182ba-python3-3.12.12-env/bin/idle' and
cockpit-plugins-env>   `/nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/bin/idle'
cockpit-plugins-env> hint: this may be caused by two different versions of the same package in buildEnv's `paths` parameter
cockpit-plugins-env> hint: `pkgs.nix-diff` can be used to compare derivations
```

### Additional context

_No response_

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.18.6, NixOS, 26.05 (Yarara), 26.05.20260121.88d3861-patched`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34pre20251217_b6add8dc`
 - nixpkgs: `/nix/store/m6ji2a8jp7w4ck7vvrjh4grs4p3n7r26-source`



### Notify maintainers

@alexandru0-dev
@andre4ik3
@lucasew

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
GitHub: https://github.com/NixOS/nixpkgs/issues/486590
