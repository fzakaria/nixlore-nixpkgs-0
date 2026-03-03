From: "DragonHunter274" <DragonHunter274@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: libnids-1.24
Date: Tue, 03 Mar 2026 02:21:46 +0000
Message-ID: <496058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/496058
X-GitHub-Login: DragonHunter274
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

Run `nix build nixpkgs#libnids`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/317866443

### Relevant log output

```console
Running phase: unpackPhase
unpacking source archive /nix/store/ypzil64jzc4vhl9rnbq0dsvxrb74lahi-source
source root is source
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Updating Autotools / GNU config script to a newer upstream version: ./config.sub
Updating Autotools / GNU config script to a newer upstream version: ./config.guess
Running phase: configurePhase
patching script interpreter paths in ./configure
./configure: interpreter directive changed from "#! /bin/sh" to "/nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/sh"
configure flags: --prefix=/nix/store/hdn8vnakcznvgsk8ng8fjdcml7g4hm8z-libnids-1.24
checking build system type... x86_64-pc-linux-gnu
checking host system type... x86_64-pc-linux-gnu
checking target system type... x86_64-pc-linux-gnu
checking for gcc... gcc
checking for C compiler default output file name... a.out
checking whether the C compiler works... yes
checking whether we are cross compiling... no
checking for suffix of executables... 
checking for suffix of object files... o
checking whether we are using the GNU C compiler... yes
checking whether gcc accepts -g... yes
checking for gcc option to accept ANSI C... none needed
checking for ranlib... ranlib
checking for a BSD-compatible install... /nix/store/d75200gb22v7p0703h5jrkgg8bqydk5q-coreutils-9.8/bin/install -c
checking how to run the C preprocessor... gcc -E
checking for egrep... grep -E
checking for ANSI C header files... no
checking for sys/types.h... yes
checking for sys/stat.h... yes
checking for stdlib.h... yes
checking for string.h... yes
checking for memory.h... yes
checking for strings.h... yes
checking for inttypes.h... yes
checking for stdint.h... yes
checking for unistd.h... yes
checking sys/time.h usability... yes
checking sys/time.h presence... yes
checking for sys/time.h... yes
checking syslog.h usability... yes
checking syslog.h presence... yes
checking for syslog.h... yes
checking for unistd.h... (cached) yes
checking for an ANSI C-conforming const... yes
checking for inline... inline
checking whether time.h and sys/time.h may both be included... yes
checking whether byte ordering is bigendian... no
checking for gettimeofday... yes
checking for socket in -lsocket... no
checking for gethostbyname in -lnsl... no
checking for libpcap... yes
checking pkg-config is at least version 0.9.0... yes
checking for GLIB... yes
checking for GTHREAD... yes
checking for g_thread_init in -lgthread-2.0... no
checking for libnet... yes
checking whether to build shared library... no
checking the name of struct icmp... struct icmphdr
checking if tcp states are defined... yes
checking for bsd-ish struct udphdr... yes
checking libnet version... looks new
configure: creating ./config.status
config.status: creating Makefile
config.status: creating src/Makefile
config.status: creating samples/Makefile
config.status: creating src/config.h
Running phase: buildPhase
build flags: SHELL=/nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/bash
cd src ; make  static
make[1]: Entering directory '/build/source/src'
gcc -c -g -O2 -D_BSD_SOURCE -DLIBNET_VER=1 -DHAVE_ICMPHDR=1 -DHAVE_TCP_STATES=1 -DHAVE_BSD_UDPHDR=1 -I.  -D_BSD_SOURCE -D_DEFAULT_SOURCE -DHAVE_NET_ETHERNET_H -I/nix/store/j359ndglk11v5j47ra66lc1vxlk2dbjw-glib-2.86.3-dev/include/glib-2.0 -I/nix/store/f7rcazhd826xlcz43il4vafv28888cgj-glib-2.86.3/lib/glib-2.0/include -pthread -I/nix/store/j359ndglk11v5j47ra66lc1vxlk2dbjw-glib-2.86.3-dev/include -I/nix/store/j359ndglk11v5j47ra66lc1vxlk2dbjw-glib-2.86.3-dev/include/glib-2.0 -I/nix/store/f7rcazhd826xlcz43il4vafv28888cgj-glib-2.86.3/lib/glib-2.0/include checksum.c
gcc -c -g -O2 -D_BSD_SOURCE -DLIBNET_VER=1 -DHAVE_ICMPHDR=1 -DHAVE_TCP_STATES=1 -DHAVE_BSD_UDPHDR=1 -I.  -D_BSD_SOURCE -D_DEFAULT_SOURCE -DHAVE_NET_ETHERNET_H -I/nix/store/j359ndglk11v5j47ra66lc1vxlk2dbjw-glib-2.86.3-dev/include/glib-2.0 -I/nix/store/f7rcazhd826xlcz43il4vafv28888cgj-glib-2.86.3/lib/glib-2.0/include -pthread -I/nix/store/j359ndglk11v5j47ra66lc1vxlk2dbjw-glib-2.86.3-dev/include -I/nix/store/j359ndglk11v5j47ra66lc1vxlk2dbjw-glib-2.86.3-dev/include/glib-2.0 -I/nix/store/f7rcazhd826xlcz43il4vafv28888cgj-glib-2.86.3/lib/glib-2.0/include ip_fragment.c
ip_fragment.c: In function 'ip_create':
ip_fragment.c:427:22: error: assignment to 'void (*)(void)' from incompatible pointer type 'void (*)(long unsigned int)' [-Wincompatible-pointer-types]
  427 |   qp->timer.function = ip_expire;       /* expire function      */
      |                      ^
ip_fragment.c:364:1: note: 'ip_expire' declared here
  364 | ip_expire(unsigned long arg)
      | ^~~~~~~~~
ip_fragment.c: In function 'ip_glue':
ip_fragment.c:486:5: error: too many arguments to function 'nids_params.syslog'; expected 0, have 4
  486 |     nids_params.syslog(NIDS_WARN_IP, NIDS_WARN_IP_OVERSIZED, qp->iph, 0);
      |     ^~~~~~~~~~~        ~~~~~~~~~~~~
In file included from ip_fragment.c:22:
nids.h:119:10: note: declared here
  119 |   void (*syslog) ();
      |          ^~~~~~
ip_fragment.c:507:7: error: too many arguments to function 'nids_params.syslog'; expected 0, have 4
  507 |       nids_params.syslog(NIDS_WARN_IP, NIDS_WARN_IP_INVLIST, qp->iph, 0);
      |       ^~~~~~~~~~~        ~~~~~~~~~~~~
nids.h:119:10: note: declared here
  119 |   void (*syslog) ();
      |          ^~~~~~
ip_fragment.c: In function 'ip_defrag':
ip_fragment.c:589:24: error: assignment to 'void (*)(void)' from incompatible pointer type 'void (*)(long unsigned int)' [-Wincompatible-pointer-types]
  589 |     qp->timer.function = ip_expire;     /* expire function */
      |                        ^
ip_fragment.c:364:1: note: 'ip_expire' declared here
  364 | ip_expire(unsigned long arg)
      | ^~~~~~~~~
ip_fragment.c:602:5: error: too many arguments to function 'nids_params.syslog'; expected 0, have 4
  602 |     nids_params.syslog(NIDS_WARN_IP, NIDS_WARN_IP_OVERSIZED, iph, 0);
      |     ^~~~~~~~~~~        ~~~~~~~~~~~~
nids.h:119:10: note: declared here
  119 |   void (*syslog) ();
      |          ^~~~~~
ip_fragment.c:633:5: error: too many arguments to function 'nids_params.syslog'; expected 0, have 4
  633 |     nids_params.syslog(NIDS_WARN_IP, NIDS_WARN_IP_OVERLAP, iph, 0);
      |     ^~~~~~~~~~~        ~~~~~~~~~~~~
nids.h:119:10: note: declared here
  119 |   void (*syslog) ();
      |          ^~~~~~
ip_fragment.c:646:5: error: too many arguments to function 'nids_params.syslog'; expected 0, have 4
  646 |     nids_params.syslog(NIDS_WARN_IP, NIDS_WARN_IP_OVERLAP, iph, 0);
      |     ^~~~~~~~~~~        ~~~~~~~~~~~~
nids.h:119:10: note: declared here
  119 |   void (*syslog) ();
      |          ^~~~~~
ip_fragment.c: In function 'ip_defrag_stub':
ip_fragment.c:718:5: error: too many arguments to function 'timer_head->function'; expected 0, have 1
  718 |     timer_head->function(timer_head->data);
      |     ^~~~~~~~~~           ~~~~~~~~~~~~~~~~
ip_fragment.c:46:10: note: declared here
   46 |   void (*function)();
      |          ^~~~~~~~
make[1]: *** [Makefile:37: ip_fragment.o] Error 1
make[1]: Leaving directory '/build/source/src'
make: *** [Makefile:10: static] Error 2
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.69, NixOS, 26.05 (Yarara), 26.05.20260208.d6c7193`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - nixpkgs: `/nix/store/gnf2ayqhb31qvgh1s9mg3aqaj9378cg7-source`

### Notify maintainers


@symphorien 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/496058
