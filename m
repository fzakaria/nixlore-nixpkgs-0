From: "chitoroagad" <chitoroagad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/xpadneo: fails to build xpadneo drv
Date: Tue, 02 Dec 2025 15:18:52 +0000
Message-ID: <467164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/467164
X-GitHub-Login: chitoroagad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

build failure when `hardware.xpadneo.enable = true;` is set and try build OS.

### Steps to reproduce

set `hardware.xpadneo.enable = true`
run `nixos-rebuild build`

### Expected behaviour

To successfully build the os.

### Screenshots

_No response_

### Relevant log output

```console
❯ nix log /nix/store/yzdpd01xxdr8qxqlwgb9rvly2r7w4rzq-xpadneo-0.9.7.drv
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/1fjs12v66sk233sdv87l8zrw7yk4a59m-source
source root is /build/source/hid-xpadneo/src
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: SHELL=/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/bash CC=/nix/store/kzq78n13l8w24jn8bx4djj79k5j717f1-gcc-14.3.0/bin/gcc LD=/nix/s>
make: Entering directory '/nix/store/pyix2bwixdp8yw4qlhqv5xsxygyf6nhy-linux-6.18-dev/lib/modules/6.18.0/build'
make[1]: Entering directory '/build/source/hid-xpadneo/src'
  CC [M]  hid-xpadneo.o
hid-xpadneo.c: In function 'xpadneo_probe':
hid-xpadneo.c:1196:21: error: implicit declaration of function 'ida_simple_get' [-Wimplicit-function-declaration]
 1196 |         xdata->id = ida_simple_get(&xpadneo_device_id_allocator, 0, 0, GFP_KERNEL);
      |                     ^~~~~~~~~~~~~~
hid-xpadneo.c: In function 'xpadneo_release_device_id':
hid-xpadneo.c:1291:17: error: implicit declaration of function 'ida_simple_remove' [-Wimplicit-function-declaration]
 1291 |                 ida_simple_remove(&xpadneo_device_id_allocator, xdata->id);
      |                 ^~~~~~~~~~~~~~~~~
make[3]: *** [/nix/store/pyix2bwixdp8yw4qlhqv5xsxygyf6nhy-linux-6.18-dev/lib/modules/6.18.0/source/scripts/Makefile.build:287: hid-xpadneo.o] Error 1
make[2]: *** [/nix/store/pyix2bwixdp8yw4qlhqv5xsxygyf6nhy-linux-6.18-dev/lib/modules/6.18.0/source/Makefile:2010: .] Error 2
make[1]: *** [/nix/store/pyix2bwixdp8yw4qlhqv5xsxygyf6nhy-linux-6.18-dev/lib/modules/6.18.0/source/Makefile:248: __sub-make] Error 2
make[1]: Leaving directory '/build/source/hid-xpadneo/src'
make: *** [/nix/store/pyix2bwixdp8yw4qlhqv5xsxygyf6nhy-linux-6.18-dev/lib/modules/6.18.0/source/Makefile:248: __sub-make] Error 2
make: Leaving directory '/nix/store/pyix2bwixdp8yw4qlhqv5xsxygyf6nhy-linux-6.18-dev/lib/modules/6.18.0/build'
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.9, NixOS, 26.05 (Yarara), 26.05.20251201.0d70460`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/jvnng29zlymijsna49wqma0hfx49zhx7-source`

### Notify maintainers


@kira-bruneau 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/467164
