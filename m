From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: linuxPackages_xanmod_latest.kernel: `mtime` is not preserved so `KBUILD_BUILD_TIMESTAMP` gets a default value of Jan 1, 1980
Date: Wed, 09 Dec 2026 19:10:07 +0000
Message-ID: <599982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/599982
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (27.05)

### Describe the bug

The default kernel at `linuxPackages_latest.kernel` sets its `src` to a tarball. Tarballs preserve `mtime`, amongst other things, so during the `unpackPhase` the `mtime` is preserved and `SOURCE_DATE_EPOCH` gets set to a reasonable value. For XanMod, and maybe other kernels, the `src` is `fetchFromGitLab`, which extracts the repository into the store. Since the store loses `mtime` data, the sources appear at Jan 1, 1970. I think there's some fallback for that, because then `SOURCE_DATE_EPOCH` gets set to 315532800, which is exactly Jan 1, 1980.

This is confirmed by running the XanMod kernel and running `uname -a`. I first spotted this when fixing this issue: https://github.com/NixOS/nixpkgs/pull/599709.

### Steps to reproduce

- Switch `boot.kernelPackages` to `linuxPackages_xanmod_latest`
- Rebuild and reboot
- Run `uname -a`

### Minimal reproducer

```nix

```

### Expected behaviour

- That the `KBUILD_BUILD_TIMESTAMP` is a useful value on XanMod and all the kernels

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.3.5-xanmod1, NixOS, 26.11 (Zokor), 26.11.20261121.2786a2a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.97.0-dev
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: signed-caches, gc
System configuration file: /etc/nix/nix.conf
User configuration files: /home/frontear/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/frontear/.nix-profile/etc/xdg/nix/nix.conf:/home/frontear/.local/state/nix/profile/etc/xdg/nix/nix.conf:/home/frontear/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/frontear/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf:/nix/store/ysq7zwg7g0j7pbpf3h06cmxpxgw0c724-gnome-settings-daemon-51.1/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/zrfzsf4jpkkjnxzmzc9blxcfs8vmsxza-lix-2.97.0-pre-20261014_3c5f629014e9/share`
 - nixpkgs: `/nix/store/g3swbqn790axfb6iqnijbjzv1g671qrc-input-farm/nixpkgs`

### Notify maintainers

@moni-dz @lovesegfault @Atemu @zzzsyyy @eljamm 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/599982
