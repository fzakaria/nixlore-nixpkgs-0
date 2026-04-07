From: "hzeller" <hzeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tclreadline: segfaults when used together with tcl-9_0
Date: Tue, 07 Apr 2026 11:43:34 +0000
Message-ID: <507575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/507575
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

When running tcl 9 together with tclreadline (with a standard tclreadline [~/.tclshrc](https://github.com/flightaware/tclreadline/blob/master/sample.tclshrc)) ... the `tclsh` crashes upon exiting with `^D`
This loos like due to tclreadline being linked against tcl 8.6 libraries not 9.x

We probably need a tclreadline variant for tcl 9



### Steps to reproduce

Use https://github.com/flightaware/tclreadline/blob/master/sample.tclshrc as ~/.tclshrc

then:
```
$ nix-shell -p tcl-9_0 tclreadline

$ gdb --args tclsh
GNU gdb (GDB) 17.1
Copyright (C) 2025 Free Software Foundation, Inc.
[...]
(gdb) run
Starting program: /nix/store/0g8fvvkya09fn4d11c7spri6zzqk6sq6-tcl-9.0.1/bin/tclsh 
[Thread debugging using libthread_db enabled]
Using host libthread_db library "/nix/store/jms7zxzm7w1whczwny5m3gkgdjghmi2r-glibc-2.42-51/lib/libthread_db.so.1".
tclsh [~/src/my/mt]   # pressing ^D here to exit


Program received signal SIGSEGV, Segmentation fault.
0x00007ffff7b53da3 in Tcl_GetStringResult () from /nix/store/4qn09hpbv6fxdcya38iff757b366y889-tcl-8.6.16/lib/libtcl8.6.so
(gdb) bt
#0  0x00007ffff7b53da3 in Tcl_GetStringResult () from /nix/store/4qn09hpbv6fxdcya38iff757b366y889-tcl-8.6.16/lib/libtcl8.6.so
#1  0x00007ffff7a6b384 in Tcl_Eval () from /nix/store/4qn09hpbv6fxdcya38iff757b366y889-tcl-8.6.16/lib/libtcl8.6.so
#2  0x00007ffff7e90648 in TclReadlineCmd () from /nix/store/18v7zlasf4hcfw344b4r5c4bdzw4dnb9-tclreadline-2.4.1/lib/libtclreadline.so
#3  0x00007ffff7c4d6eb in TclNRRunCallbacks () from /nix/store/0g8fvvkya09fn4d11c7spri6zzqk6sq6-tcl-9.0.1/lib/libtcl9.0.so
#4  0x00007ffff7c4fdc0 in TclEvalEx () from /nix/store/0g8fvvkya09fn4d11c7spri6zzqk6sq6-tcl-9.0.1/lib/libtcl9.0.so
#5  0x00007ffff7d3384b in Tcl_FSEvalFileEx () from /nix/store/0g8fvvkya09fn4d11c7spri6zzqk6sq6-tcl-9.0.1/lib/libtcl9.0.so
#6  0x00007ffff7d33b0b in Tcl_EvalFile () from /nix/store/0g8fvvkya09fn4d11c7spri6zzqk6sq6-tcl-9.0.1/lib/libtcl9.0.so
#7  0x00007ffff7d40156 in Tcl_SourceRCFile () from /nix/store/0g8fvvkya09fn4d11c7spri6zzqk6sq6-tcl-9.0.1/lib/libtcl9.0.so
#8  0x00007ffff7d40794 in Tcl_MainEx () from /nix/store/0g8fvvkya09fn4d11c7spri6zzqk6sq6-tcl-9.0.1/lib/libtcl9.0.so
#9  0x00005555555550df in main ()
(gdb) 
```

Note how the tcl 9 libraries call libtclreadline which then calls into tcl 8.6 libs. Which probably results in the uintentended side-effects.

### Expected behaviour

No segfault :)
Maybe there needs to be some tclreadline-9_0 or some other way to inject the tcl/tk version to use ?

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.19.9, NixOS, 26.05 (Yarara), 26.05pre967235.6c9a78c09ff4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/2ygmfzpa1lf00r7whc8rd4nm6zvzca26-nixos/nixos`


### Notify maintainers

@fgaz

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
GitHub: https://github.com/NixOS/nixpkgs/issues/507575
