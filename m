From: "tillnelown" <tillnelown@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: drbd
Date: Fri, 23 Oct 2026 06:16:21 +0000
Message-ID: <577682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/577682
X-GitHub-Login: tillnelown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

$ nix repl
Nix 2.34.8
Type :? for help.
nix-repl> :lf github:nixos/nixpkgs/nixos-26.05
Added 17 variables.
_type, checks, devShells, formatter, htmlDocs, inputs, lastModified, lastModifiedDate, legacyPackages, lib, narHash, nixosModules, outPath, outputs, rev, shortRev, sourceInfo

nix-repl> :b outputs.legacyPackages.x86_64-linux.linuxPackages.drbd
[...]
nix-repl> :lf github:nixos/nixpkgs/nixos-unstable
Added 17 variables.
_type, checks, devShells, formatter, htmlDocs, inputs, lastModified, lastModifiedDate, legacyPackages, lib, narHash, nixosModules, outPath, outputs, rev, shortRev, sourceInfo

nix-repl> :b outputs.legacyPackages.x86_64-linux.linuxPackages.drbd
[...]

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
$ nix repl
Nix 2.34.8
Type :? for help.
nix-repl> :lf github:nixos/nixpkgs/nixos-26.05
Added 17 variables.
_type, checks, devShells, formatter, htmlDocs, inputs, lastModified, lastModifiedDate, legacyPackages, lib, narHash, nixosModules, outPath, outputs, rev, shortRev, sourceInfo

nix-repl> :b outputs.legacyPackages.x86_64-linux.linuxPackages.drbd
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
error: Cannot build '/nix/store/gjii6yxr3nsn4n2dpz47s5gc9w795ydj-drbd-9.2.16.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/isv7y25m8jrgzvc5vqqabrir94himxp2-drbd-9.2.16
       Last 25 log lines:
       >       |                                      |
       >       |                                      struct sockaddr *
       > drbd_transport_tcp.c:1033:38: note: expected 'struct sockaddr_unsized *' but argument is of type 'struct sockaddr *'
       > make[4]: *** [/nix/store/gqc6scjb8w1xm5qy46s7vz2zzjqi48pq-linux-6.18.57-dev/lib/modules/6.18.57/source/scripts/Makefile.build:287: drbd_transport_tcp.o] Error 1
       > make[4]: *** Waiting for unfinished jobs....
       > drbd_transport_lb-tcp.c: In function 'dtl_try_connect':
       > drbd_transport_lb-tcp.c:626:37: error: passing argument 2 of 'sock->ops->bind' from incompatible pointer type [-Wincompatible-pointer-types]
       >   626 |         what = "bind before connect";
       >       |                                     ^
       >       |                                     |
       >       |                                     struct sockaddr *
       > drbd_transport_lb-tcp.c:626:37: note: expected 'struct sockaddr_unsized *' but argument is of type 'struct sockaddr *'
       > drbd_transport_lb-tcp.c: In function 'dtl_init_listener':
       > drbd_transport_lb-tcp.c:1081:38: error: passing argument 2 of 's_listen->ops->bind' from incompatible pointer type [-Wincompatible-pointer-types]
       >  1081 |
       >       |                                      ^
       >       |                                      |
       >       |                                      struct sockaddr *
       > drbd_transport_lb-tcp.c:1081:38: note: expected 'struct sockaddr_unsized *' but argument is of type 'struct sockaddr *'
       > make[4]: *** [/nix/store/gqc6scjb8w1xm5qy46s7vz2zzjqi48pq-linux-6.18.57-dev/lib/modules/6.18.57/source/scripts/Makefile.build:287: drbd_transport_lb-tcp.o] Error 1
       > make[3]: *** [/nix/store/gqc6scjb8w1xm5qy46s7vz2zzjqi48pq-linux-6.18.57-dev/lib/modules/6.18.57/source/Makefile:2050: .] Error 2
       > make[2]: *** [/nix/store/gqc6scjb8w1xm5qy46s7vz2zzjqi48pq-linux-6.18.57-dev/lib/modules/6.18.57/source/Makefile:248: __sub-make] Error 2
       > make[1]: *** [Makefile:248: kbuild] Error 2
       > make[1]: Leaving directory '/build/drbd-9.2.16/drbd'
       > make: *** [Makefile:131: module] Error 2
       For full logs, run:
         nix log /nix/store/gjii6yxr3nsn4n2dpz47s5gc9w795ydj-drbd-9.2.16.drv
[0 built (1 failed)]
nix-repl> :lf github:nixos/nixpkgs/nixos-unstable
Added 17 variables.
_type, checks, devShells, formatter, htmlDocs, inputs, lastModified, lastModifiedDate, legacyPackages, lib, narHash, nixosModules, outPath, outputs, rev, shortRev, sourceInfo

nix-repl> :b outputs.legacyPackages.x86_64-linux.linuxPackages.drbd
error: Cannot build '/nix/store/gr49mzcbi8q4r0p8gnnsn59l6m9njrqn-drbd-9.3.3.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/zz5i93bxv47ghnbh9zphd5jg6b1vxx0r-drbd-9.3.3
       Last 25 log lines:
       >   CC [M]  drbd_transport_lb-tcp.o
       >   CC [M]  drbd_transport_rdma.o
       >   CC [M]  drbd_strings.o
       > /build/drbd-9.3.3/drbd/drbd_transport_tcp.c: In function 'dtt_try_connect':
       > /build/drbd-9.3.3/drbd/drbd_transport_tcp.c:522:44: error: passing argument 2 of 'socket->ops->connect' from incompatible pointer type [-Wincompatible-pointer-types]
       >   522 |         err = socket->ops->connect(socket, (struct sockaddr_unsized *) &peer_addr,                                                                                                                        >       |                                            ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
       >       |                                            |
       >       |                                            struct sockaddr_unsized *
       > /build/drbd-9.3.3/drbd/drbd_transport_tcp.c:522:44: note: expected 'struct sockaddr *' but argument is of type 'struct sockaddr_unsized *'
       > /build/drbd-9.3.3/drbd/drbd_transport_lb-tcp.c: In function 'dtl_try_connect':
       > /build/drbd-9.3.3/drbd/drbd_transport_lb-tcp.c:706:40: error: passing argument 2 of 'sock->ops->connect' from incompatible pointer type [-Wincompatible-pointer-types]
       >   706 |         err = sock->ops->connect(sock, (struct sockaddr_unsized *) &peer_addr,
       >       |                                        ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
       >       |                                        |
       >       |                                        struct sockaddr_unsized *
       > /build/drbd-9.3.3/drbd/drbd_transport_lb-tcp.c:706:40: note: expected 'struct sockaddr *' but argument is of type 'struct sockaddr_unsized *'
       > make[4]: *** [/nix/store/l0i0yp2lf9xwlfjvab889sc5fppp9vmp-linux-6.18.57-dev/lib/modules/6.18.57/source/scripts/Makefile.build:287: drbd_transport_tcp.o] Error 1
       > make[4]: *** Waiting for unfinished jobs....
       > make[4]: *** [/nix/store/l0i0yp2lf9xwlfjvab889sc5fppp9vmp-linux-6.18.57-dev/lib/modules/6.18.57/source/scripts/Makefile.build:287: drbd_transport_lb-tcp.o] Error 1
       > make[3]: *** [/nix/store/l0i0yp2lf9xwlfjvab889sc5fppp9vmp-linux-6.18.57-dev/lib/modules/6.18.57/source/Makefile:2050: .] Error 2
       > make[2]: *** [/nix/store/l0i0yp2lf9xwlfjvab889sc5fppp9vmp-linux-6.18.57-dev/lib/modules/6.18.57/source/Makefile:248: __sub-make] Error 2
       > make[1]: *** [Makefile:248: kbuild] Error 2
       > make[1]: Leaving directory '/build/drbd-9.3.3/drbd'
       > make: *** [Makefile:127: module] Error 2
       For full logs, run:
         nix log /nix/store/gr49mzcbi8q4r0p8gnnsn59l6m9njrqn-drbd-9.3.3.drv
[1 built (2 failed), 42 copied (3.8 GiB), 1.1 GiB DL]
```

### Additional context

The drbd package builds, the kernel module doesn't. 

The kernel module had 9 updates since the one that's currently in nixpkgs, maybe that helps the kernel build but the substitutions need to be changed.
https://pkg.linbit.com/

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.2.10, NixOS, 26.05 (Yarara), 26.05.20261012.7993f34`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/5asg9p28d93d13jq7ddpqc25djza5wml-source`

### Notify maintainers

@birkb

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
GitHub: https://github.com/NixOS/nixpkgs/issues/577682
