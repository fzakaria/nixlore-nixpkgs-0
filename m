From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/hyprland: cache miss with default configuration
Date: Sat, 31 Oct 2026 00:08:45 +0000
Message-ID: <581197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/581197
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

On my machine, I have noticed that I now have to build `hyprland` instead of getting a cache hit from `cache.nixos.org`.

I have diffed the derivations and [this PR](https://github.com/NixOS/nixpkgs/pull/576493) appears to be the reason.

I only use the defaults for `programs.hyprland`.

The default for [programs.hyprland.withUWSM](https://github.com/NixOS/nixpkgs/blob/1c89083e451e891152365b799595cf7790a43325/nixos/modules/programs/wayland/hyprland.nix#L43-L55) is `false`. [This PR](https://github.com/NixOS/nixpkgs/pull/576493) sets the default `withUWSM` in `pkgs/by-name/hy/hyprland/package.nix` to be equal to `withSystemd`. Which for the vast majority of systems is `true`. Thus the default `hyprland` program configuration has `withUWSM = false`, but Hydra is building  the package with `withUWSM = true`.

This means that anyone using the `hyprland` defaults will get a cache hit, which seems odd.

I think that this might cause some issues when NixOS 26.11 is released.

### Steps to reproduce

Set `programs.hyprland.enable = true` with all other configuration as defaults on a NixOS system using `systemd`. Rebuild. Get a cache miss.

### Expected behaviour

A user using the default configuration should not get a cache miss.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.3.0, NixOS, 26.11 (Zokor), 26.11.20261027.31ecbac`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - nixpkgs: `/nix/store/18x118c69rbcbnl59jv4s8xizz71s96w-source`

### Notify maintainers

@NixOS/hyprland 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/581197
