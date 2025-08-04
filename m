From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: perl: require 'sys/ioctl.ph'; doesn't work
Date: Mon, 04 Aug 2025 13:37:06 +0000
Message-ID: <430927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/430927
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

I'm trying to run a [script](https://git.mork.no/wwan.git/tree/scripts/swi_setusbcomp.pl) that contains lines like these:

```
require 'sys/ioctl.ph';
```

This fails with our perl distribution.

A small reproducer from the [Arch Forums](https://bbs.archlinux.org/viewtopic.php?id=199495):

```
perl -e 'require "sys/ioctl.ph"; ioctl(STDIN, &TIOCSTI, $_) for split "", join " ", @ARGV' echo test
```

They mention a `(cd /usr/include; sudo h2ph -r -l .)` worked for them, which obviously wouldn't work for us.

I looked around in nixpkgs, and found `pkgs/by-name/lo/longview/package.nix`, which does do something similar for other `.ph` files: https://github.com/NixOS/nixpkgs/blob/a465ffad03199349dacc7b66871764db5acd4355/pkgs/by-name/lo/longview/package.nix#L62-L66

It might make sense to just do this for all header files in glibc, and put it in `$PERL5LIB` by default.

cc @rvl 


### Steps to reproduce

```
perl -e 'require "sys/ioctl.ph"; ioctl(STDIN, &TIOCSTI, $_) for split "", join " ", @ARGV' echo test
```

### System metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 6.15.8-asahi, NixOS, 25.11 (Xantusia), 25.11pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.91.3
System type: aarch64-linux
Additional system types: x86_64-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/flokli/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/flokli/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/flokli/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/flokli/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf:/nix/store/jyq5kj3q08fpwfyc7j9xmk2x4mb28j1n-gnome-settings-daemon-48.1/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/s8nbqghmk14g6mmg34mw79hz37ldab18-lix-2.91.3/share`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

### Notify maintainers

perl maintainers: @stigtsp @marcusramberg @zakame 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/430927
