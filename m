From: "Kirottu" <Kirottu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/tuned: Profile auto switching based on battery state is broken by default
Date: Tue, 05 Aug 2025 07:36:08 +0000
Message-ID: <431105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431105
X-GitHub-Login: Kirottu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

The new tuned module works otherwise, but the automatic battery switching for profiles (as is enabled by default in `services.tuned.ppdSettings.main.battery_detection`) does not work due to the lack of upower. There seems to be no documentation on the requirement  to manually enable upower (via `services.upower.enable = true`).

### Steps to reproduce

On a battery enabled system, enable the tuned service with `services.tuned.enable = true`, then observe with `tuned-adm active` how the `balanced-battery` profile is never selected if the AC adapter is unplugged.

### Expected behaviour

The profile would automatically switch correctly

### Screenshots

_No response_

### Relevant log output

```console
From tuned-ppd, when ran with the `--debug` flag:

2025-08-05 10:29:07,185 DEBUG    tuned.ppd.controller: org.freedesktop.DBus.Error.ServiceUnknown: The name org.freedesktop.UPower was not provided by any .service files
```

### Additional context

_No response_

### System metadata

fetching path input 'path:/nix/store/4danq4f7rxpsax7bx18709c533v9krii-source'
 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.0, NixOS, 25.11 (Xantusia), 25.11.20250803.5b09dc4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.3
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/kirottu/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/kirottu/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/kirottu/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/kirottu/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/56yfzcswfrd234zq4mz0qvrn2iks1frb-lix-2.93.3/share`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/4danq4f7rxpsax7bx18709c533v9krii-source`


### Notify maintainers

@getchoo 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/431105
