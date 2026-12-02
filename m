From: "bnuuydev" <bnuuydev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: openscad-unstable
Date: Wed, 02 Dec 2026 04:10:09 +0000
Message-ID: <596414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/596414
X-GitHub-Login: bnuuydev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (27.05)

### Steps to reproduce

Failed to build in my NixOS flake after updating to the latest nixpkgs version. If you're on an up-to-date version of nixpkgs (containing the PR that caused this breakage) then just run:
`nix build nixpkgs#openscad-unstable`

My system info lower down will show out of date, but I can assure you that this was on the most current version, and that I have tested this myself.

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/355836757

### Relevant log output

```console
Start 2784: lazyunion-preview_2d-3d
2785/2851 Test #2779: lazyunion-preview_lazyunion-intersection-for .........................................***Failed    0.91 sec
Excluding lines based on regex: ^TRACE:\s*\*\*\* Excluding \d+ frames \*\*\*\s*$
lazyunion-intersection-for
run_test() cmdline: /build/source/build/openscad /build/source/tests/data/scad/experimental/lazyunion-intersection-for.scad --enable=lazy-union -o /build/source/build/tests/output/lazyunion-preview/lazyunion-intersection-for-actual.png
using font directory: /build/source/tests/data/ttf
stderr output: Compiling design (CSG Products normalization)...
Normalized CSG tree has 4 elements
MESA-EGL: warning: Not allowed to force software rendering when API explicitly selects a hardware device.
Failed to create /homeless-shelter for shader cache (Permission denied)---disabling.

Error: openscad failed with return code -11
```

### Additional context

The build phase completed successfully. There were 149 failures in the check phase, but as far as I could tell by searching through the log, all had the same form, failing to "create /homeless-shelter for shader cache". The following appeared in the log 149 times:

```
Failed to create /homeless-shelter for shader cache (Permission denied)---disabling.

Error: openscad failed with return code -11
```

I believe that #593792 is the PR that introduced this change. This is corroborated by @bendlas's comment.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.2.11, NixOS, 26.11 (Zokor), 26.11.20261020.02c087f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.95.4
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/clara/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/clara/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/clara/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/clara/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/clara/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/ib5pqhkh5vxvr2xa9dw454fy341rxk7d-lix-2.95.4/share`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/87lfqfz7mc5dm4w75qikxhd6lkr9jisr-source`

### Notify maintainers

@hzeller @pca006132 @7c6f434c @eclairevoyant 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/596414
