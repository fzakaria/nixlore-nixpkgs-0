From: "mourogurt" <mourogurt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: softether
Date: Wed, 18 Feb 2026 09:04:39 +0000
Message-ID: <491680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/491680
X-GitHub-Login: mourogurt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

```bash
nix shell nixpkgs#softether
```

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/319821363

### Relevant log output

```console
softether> Running phase: unpackPhase
softether> unpacking source archive /nix/store/iqrvwj1kds4abckq7rvj8k2hb3vq2iiw-source
softether> source root is source
softether> Running phase: patchPhase
softether> Running phase: updateAutotoolsGnuConfigScriptsPhase
softether> Running phase: configurePhase
softether> ---------------------------------------------------------------------
softether> SoftEther VPN for Unix
softether> 
softether> Copyright (c) Daiyuu Nobori.
softether> Copyright (c) SoftEther VPN Project, University of Tsukuba, Japan.
softether> Copyright (c) SoftEther Corporation.
softether> Copyright (c) all contributors on SoftEther VPN project in GitHub.
softether> 
softether> License: The Apache License, Version 2.0
softether> 
softether> Read and understand README.TXT, LICENSE.TXT and WARNING.TXT before use.
softether> ---------------------------------------------------------------------
softether> 
softether> Welcome to the corner-cutting configure script !
softether> 
softether> The Makefile is generated. Run 'make' to build SoftEther VPN.
softether> patching script interpreter paths in ./configure
softether> ./configure: interpreter directive changed from "#!/bin/sh" to "/nix/store/hkbylipx1iiawqdcjv858p501wv81bpm-bash-interactive-5.3p3/bin/sh"
softether> configure flags: --prefix=/nix/store/lxv9amk3x3fqd97zc2ldkxjr3w6aifg0-softether-4.44-9807-rtm
softether> ---------------------------------------------------------------------
softether> SoftEther VPN for Unix
softether> 
softether> Copyright (c) Daiyuu Nobori.
softether> Copyright (c) SoftEther VPN Project, University of Tsukuba, Japan.
softether> Copyright (c) SoftEther Corporation.
softether> Copyright (c) all contributors on SoftEther VPN project in GitHub.
softether> 
softether> License: The Apache License, Version 2.0
softether> 
softether> Read and understand README.TXT, LICENSE.TXT and WARNING.TXT before use.
softether> ---------------------------------------------------------------------
softether> 
softether> Welcome to the corner-cutting configure script !
softether> 
softether> The Makefile is generated. Run 'make' to build SoftEther VPN.
softether> Running phase: buildPhase
softether> Running phase: installPhase
softether> install flags: SHELL=/nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/bash install
softether> gcc -DNDEBUG -DVPN_SPEED -DUNIX -DUNIX_LINUX -DCPU_64 -D_REENTRANT -DREENTRANT -D_THREAD_SAFE -D_THREADSAFE -DTHREAD_SAFE -DTHREADSAFE -D_FILE_OFFSET_BITS=64 -I./src/ -I./src/Cedar/ -I./src/Mayaqua/ -O2 -fsigned-char -m64 -c src/Mayaqua/Cfg.c -o tmp/objs/Mayaqua/Cfg.o
softether> In file included from ./src/Mayaqua/Mayaqua.h:334,
softether>                  from src/Mayaqua/Cfg.c:116:
softether> ./src/Mayaqua/MayaType.h:262:33: error: 'bool' cannot be defined via 'typedef'
softether>   262 | typedef unsigned int            bool;
softether>       |                                 ^~~~
softether> ./src/Mayaqua/MayaType.h:262:33: note: 'bool' is a keyword with '-std=c23' onwards
softether> ./src/Mayaqua/MayaType.h:262:1: warning: useless type name in empty declaration
softether>   262 | typedef unsigned int            bool;
softether>       | ^~~~~~~
softether> make: *** [Makefile:111: tmp/objs/Mayaqua/Cfg.o] Error 1
error: Cannot build '/nix/store/bfxg1n6pfg7xf3gzjqgv1krz96xz6z2g-softether-4.44-9807-rtm.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/lxv9amk3x3fqd97zc2ldkxjr3w6aifg0-softether-4.44-9807-rtm
       Last 25 log lines:
       > Copyright (c) SoftEther Corporation.
       > Copyright (c) all contributors on SoftEther VPN project in GitHub.
       >
       > License: The Apache License, Version 2.0
       >
       > Read and understand README.TXT, LICENSE.TXT and WARNING.TXT before use.
       > ---------------------------------------------------------------------
       >
       > Welcome to the corner-cutting configure script !
       >
       > The Makefile is generated. Run 'make' to build SoftEther VPN.
       > Running phase: buildPhase
       > Running phase: installPhase
       > install flags: SHELL=/nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/bash install
       > gcc -DNDEBUG -DVPN_SPEED -DUNIX -DUNIX_LINUX -DCPU_64 -D_REENTRANT -DREENTRANT -D_THREAD_SAFE -D_THREADSAFE -DTHREAD_SAFE -DTHREADSAFE -D_FILE_OFFSET_BITS=64 -I./src/ -I./src/Cedar/ -I./src/Mayaqua/ -O2 -fsigned-char -m64 -c src/Mayaqua/Cfg.c -o tmp/objs/Mayaqua/Cfg.o
       > In file included from ./src/Mayaqua/Mayaqua.h:334,
       >                  from src/Mayaqua/Cfg.c:116:
       > ./src/Mayaqua/MayaType.h:262:33: error: 'bool' cannot be defined via 'typedef'
       >   262 | typedef unsigned int            bool;
       >       |                                 ^~~~
       > ./src/Mayaqua/MayaType.h:262:33: note: 'bool' is a keyword with '-std=c23' onwards
       > ./src/Mayaqua/MayaType.h:262:1: warning: useless type name in empty declaration
       >   262 | typedef unsigned int            bool;
       >       | ^~~~~~~
       > make: *** [Makefile:111: tmp/objs/Mayaqua/Cfg.o] Error 1
       For full logs, run:
         nix log /nix/store/bfxg1n6pfg7xf3gzjqgv1krz96xz6z2g-softether-4.44-9807-rtm.drv
error: Cannot build '/nix/store/l9y4dkabqlib8kb56jrf85mrmk2qgfrz-softether-4.44-9807-rtm_fish-completions.drv'.
```

### Additional context

_No response_

### System metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.5, NixOS, 26.05 (Yarara), 26.05.20260116.c642407`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+2`
 - channels(root): `""`
 - channels(zatm8): `""`
 - nixpkgs: `/nix/store/9j9vd37rhj7v8yhs316dkxbmn6mafhg1-source`
```

### Notify maintainers


@rick68 
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/491680
