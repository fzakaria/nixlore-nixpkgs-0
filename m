From: "ppom0" <ppom0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lvm2: `pvmove` fails to run because it doesn't load `dm-mirror`
Date: Wed, 09 Dec 2026 09:42:24 +0000
Message-ID: <599769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/599769
X-GitHub-Login: ppom0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.11)

### Describe the bug

Trying to use `pvmove`, I got the following error:

```
  Required device-mapper target(s) not detected in your kernel.
```

After a web search, I found [this Debian issue](https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=293545) (from 2005!)
that suggests the `dm-mirror` kernel module should be autoloaded when running `pvmove`.

So I ran `modprobe dm-mirror` and then `pvmove` ran successfully.

I think NixOS should mirror Debian's patch, athough it's not clear to me where it is.

### Steps to reproduce

On a system which uses LVM2, try to run `pvmove /dev/sdX` without loading `dm-mirror` first.

### System metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.67, NixOS, 26.05 (Yarara), 26.05.15805.a98cb21adce9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.94.3
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/ppom/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/ppom/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/ppom/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/ppom/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/6n4axnhcm8wdc3y2wxarz3i17lba530r-lix-2.94.3/share`
 - channels(root): `"nixos-26.05-small, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

### Notify maintainers

@ajs124 @7c6f434c 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/599769
