From: "Pleune" <Pleune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: keepassxc: crashes with --pw-stdin
Date: Thu, 19 Feb 2026 17:00:15 +0000
Message-ID: <492174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/492174
X-GitHub-Login: Pleune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

For some reason, keepassxc built with nix crashes wit `--pw-stdin` but not when I'm using a ubuntu package or etc.

I get a backtrace from gdb:


### Steps to reproduce

nix run github:NixOS/nixpkgs/nixos-25.11#keepassxc -- --pw-stdin ~/Documents/keepass.kdbx

### Expected behaviour

no segfault

### Screenshots

_No response_

### Relevant log output

```console
Thread 1 ".keepassxc-wrap" received signal SIGSEGV, Segmentation fault.
0x00007ffff6bb3c1b in QWidgetPrivate::showChildren(bool) () from /nix/store/85zzb8dci9rvw2kdwb6pf1xcfj1nh7x1-qtbase-5.15.18/lib/libQt5Widgets.so.5
(gdb) bt
#0  0x00007ffff6bb3c1b in QWidgetPrivate::showChildren(bool) () from /nix/store/85zzb8dci9rvw2kdwb6pf1xcfj1nh7x1-qtbase-5.15.18/lib/libQt5Widgets.so.5
#1  0x00007ffff6bb3dbf in QWidgetPrivate::show_helper() () from /nix/store/85zzb8dci9rvw2kdwb6pf1xcfj1nh7x1-qtbase-5.15.18/lib/libQt5Widgets.so.5
#2  0x00007ffff6bb6f35 in QWidgetPrivate::setVisible(bool) () from /nix/store/85zzb8dci9rvw2kdwb6pf1xcfj1nh7x1-qtbase-5.15.18/lib/libQt5Widgets.so.5
#3  0x00007ffff6bb3d19 in QWidgetPrivate::showChildren(bool) () from /nix/store/85zzb8dci9rvw2kdwb6pf1xcfj1nh7x1-qtbase-5.15.18/lib/libQt5Widgets.so.5
#4  0x00007ffff6bb3dbf in QWidgetPrivate::show_helper() () from /nix/store/85zzb8dci9rvw2kdwb6pf1xcfj1nh7x1-qtbase-5.15.18/lib/libQt5Widgets.so.5
#5  0x00007ffff6bb6f35 in QWidgetPrivate::setVisible(bool) () from /nix/store/85zzb8dci9rvw2kdwb6pf1xcfj1nh7x1-qtbase-5.15.18/lib/libQt5Widgets.so.5
#6  0x000055555565a17d in MainWindow::bringToFront() ()
#7  0x0000555555642a18 in main ()
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.0-94-generic, Ubuntu, 22.04.5 LTS (Jammy Jellyfish), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.33.1`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/i2rig8pjy2jml7ym37hdsa5pz02cyghp-nixpkgs/nixpkgs`


### Notify maintainers

@SigmaSquadron @ryand56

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
GitHub: https://github.com/NixOS/nixpkgs/issues/492174
