From: "IllustratedMan-code" <IllustratedMan-code@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: gtksourceview (meson build timeout)
Date: Mon, 08 Dec 2025 16:48:20 +0000
Message-ID: <469034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/469034
X-GitHub-Login: IllustratedMan-code
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Steps to reproduce

This bug may not be strictly reproducible, but is essentially the same problem that was solved in https://github.com/NixOS/nixpkgs/pull/356589. `gtksourceview` uses its own checkphase, instead of the `mesonCheckPhase` that disables the timeout. 

This bug can be reproduced by running a nixos-rebuild-switch (with many jobs taking up CPU time) which needs to build `gtksourceview`, causing meson to take longer than the 30 second time limit. I ran into this failure during a system upgrade to 25.11.

### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

_No response_

### Relevant log output

```console
> Summary of Failures:
       >
       > 26/26 test-language-specs       TIMEOUT        30.13s   killed by signal 15 SIGTERM
       >
       > Ok:                25
       > Fail:              0
       > Timeout:           1
       >
```

### Additional context

See https://github.com/NixOS/nixpkgs/issues/247024

This bug could be easily resolved by disabling the timeout, see: https://github.com/NixOS/nixpkgs/blob/3e12aa6ced07663b07346489c4dcb443887b5534/pkgs/by-name/me/meson/setup-hook.sh#L63

Also, this bug can be worked around by spamming `nixos-rebuild-switch` until `gtksourceview`'s checkphase manages to run in less than 30 seconds.

### System metadata

fetching path input 'path:/nix/store/mmbrs76ksccdn0bvvqs4plivwh6xlcs5-source'
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.48, NixOS, 25.11 (Xantusia), 25.11.20251206.d9bc5c7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.3
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/david/.config/nix/nix.conf:/nix/store/z3i9inzwdhjwmvdpind9d6h20z5jf0dp-stylix-kde-config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/david/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/david/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/david/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/kg6pv5f01vj5w6k7scy2zfvnkcgbifcw-lix-2.93.3/share`
 - nixpkgs: `/nix/store/mmbrs76ksccdn0bvvqs4plivwh6xlcs5-source`

### Notify maintainers

@bobby285271 @dasj19 @hedning @jtojnar

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/469034
