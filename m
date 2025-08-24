From: "surfaceflinger" <surfaceflinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: scx.cscheds
Date: Sun, 24 Aug 2025 21:13:17 +0000
Message-ID: <436580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/436580
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

1. `nix build github:nixos/nixpkgs/cd06dcae53ade8da264967f9e944a1d332b0beeb#scx.cscheds -L`

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
error: builder for '/nix/store/2692f9022ssx18y6m1lnjbdhmgwd8r9c-scx_cscheds-1.0.14.drv' failed with exit code 126;
       last 25 log lines:
       >     prefix       : /nix/store/pacsgg1wpg0yi710x3dpybjxp2yqxgni-scx_cscheds-1.0.14
       >     sbindir      : /nix/store/5183rdvlc0crxrp712f368pkhy3fchi6-scx_cscheds-1.0.14-bin/sbin
       >     systemd      : disabled
       >     wrap_mode    : nodownload
       >
       > Found ninja-1.13.1 at /nix/store/nrq9nb3zpnc70wjqwkkf3bq9g261l4ak-ninja-1.13.1/bin/ninja
       > mesonConfigurePhase: enabled\ parallel\ building
       > Running phase: buildPhase
       > build flags: -j12
       > [1/58] Generating bpftool_target with a custom command
       > FAILED: [code=126] bpftool_dummy.c.__PHONY__
       > /nix/store/3jf01w0j95g6wkgrx6bx3yj0j94pn2j1-bash /build/source/meson-scripts/build_bpftool /nix/store/zjl3cfsqvwiz2g943sm15n1gghv793m3-jq-1.8.1-bin/bin/jq /nix/store/3aliwf9m0ji0fvpb6dg5hhp691fsvi1p-gnumake-4.4.1/bin/make /build/source/build/bpftool/src 12
       > /nix/store/zjl3cfsqvwiz2g943sm15n1gghv793m3-jq-1.8.1-bin/bin/jq: /nix/store/zjl3cfsqvwiz2g943sm15n1gghv793m3-jq-1.8.1-bin/bin/jq: cannot execute binary file
       > [2/58] Compiling C object cc_cflags_probe.p/meson-scripts_cc_cflags_probe.c.o
       > [3/58] Compiling C object lib/scxtest/libscxtest.a.p/overrides.c.o
       > [4/58] Compiling C object lib/scxtest/libscxtest.a.p/scx_test.c.o
       > [5/58] Compiling C object lib/scxtest/libscxtest.a.p/scx_test_cpumask.c.o
       > [6/58] Compiling C object lib/scxtest/libscxtest.a.p/scx_test_map.c.o
       > [7/58] Compiling C object lib/libscxlib_test.a.p/cpumask.bpf.c.o
       > [8/58] Compiling C object lib/libscxlib_test.a.p/bitmap.bpf.c.o
       > [9/58] Compiling C object lib/libscxlib_test.a.p/arena.bpf.c.o
       > [10/58] Compiling C object lib/libscxlib_test.a.p/sdt_task.bpf.c.o
       > [11/58] Compiling C object lib/libscxlib_test.a.p/sdt_alloc.bpf.c.o
       > [12/58] Generating libbpf with a custom command
       > ninja: build stopped: subcommand failed.
       For full logs, run 'nix log /nix/store/2692f9022ssx18y6m1lnjbdhmgwd8r9c-scx_cscheds-1.0.14.drv'.
error: 1 dependencies of derivation '/nix/store/d22wcg287cmpdw1vmhijgfmf5k0b3qn2-scx_rustscheds-1.0.14.drv' failed to build
error: 1 dependencies of derivation '/nix/store/s6ag0p756wlgavcyg8wbcivn4sfkv5v3-system-path.drv' failed to build
```

### Additional context

idk if this is happening on any branch yet, I'm building master

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.12.42-xanmod1, NixOS, 25.11 (Xantusia), 25.11pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.91.3
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/nat/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/nat/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/nat/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/nat/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf:/nix/store/3wd8d2j20a5ij99wv9c1jlsbpa5908f5-gnome-settings-daemon-48.1/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/65i985r9vf6jvhcpncj8yvk43851ln08-lix-2.91.3/share`
 - nixpkgs: `/nix/store/ra1d5rmdjp6jwia761ww36jijwn5jpx0-source`

### Notify maintainers

@johnrtitor @Gliczy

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
GitHub: https://github.com/NixOS/nixpkgs/issues/436580
