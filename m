From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: udevil
Date: Wed, 31 Dec 2025 12:05:45 +0000
Message-ID: <475579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/475579
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

Master

### Steps to reproduce

nix-build -A udevil

### Can Hydra reproduce this build failure?

Hydra is currently rebuilding this package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
udevil....................................... : Version 0.4.4

Linux device support......................... : libudev
mount program................................ : /nix/store/i05qa489majbwyhkmyv610h5d4k7rkl0-util-linux-2.41.2-bin/bin/mount
umount program............................... : /nix/store/i05qa489majbwyhkmyv610h5d4k7rkl0-util-linux-2.41.2-bin/bin/umount
losetup program.............................. : /nix/store/i05qa489majbwyhkmyv610h5d4k7rkl0-util-linux-2.41.2-bin/bin/losetup
setfacl program.............................. : /nix/store/z48slxwg87dkjh83ihjqydrw3fb28kav-acl-2.3.2-bin/bin/setfacl
Install devmon systemd service files ?....... : yes
Installation Prefix.......................... : /nix/store/vw5mhzjdss4n3lw6s9dg0yhnil4hn52h-udevil-0.4.4
      The binary will be installed as /nix/store/vw5mhzjdss4n3lw6s9dg0yhnil4hn52h-udevil-0.4.4/bin/udevil
sysconfdir................................... : /nix/store/vw5mhzjdss4n3lw6s9dg0yhnil4hn52h-udevil-0.4.4/etc
      The configuration will be installed in /nix/store/vw5mhzjdss4n3lw6s9dg0yhnil4hn52h-udevil-0.4.4/etc/udevil

Homepage: http://ignorantguru.github.io/udevil/

Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: SHELL=/nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/bash
make  all-recursive
make[1]: Entering directory '/build/source'
Making all in etc
make[2]: Entering directory '/build/source/etc'
make[2]: Nothing to be done for 'all'.
make[2]: Leaving directory '/build/source/etc'
Making all in po
make[2]: Entering directory '/build/source/po'
grep: warning: stray \ before #
grep: warning: stray \ before #
grep: warning: stray \ before #
file=`echo de | sed 's,.*/,,'`.gmo \
  && rm -f $file && /nix/store/1dax567dy7cf55x25a1ryg6z6hl3lvzw-gettext-0.25.1/bin/msgfmt -o $file de.po
file=`echo es | sed 's,.*/,,'`.gmo \
  && rm -f $file && /nix/store/1dax567dy7cf55x25a1ryg6z6hl3lvzw-gettext-0.25.1/bin/msgfmt -o $file es.po
file=`echo fr | sed 's,.*/,,'`.gmo \
  && rm -f $file && /nix/store/1dax567dy7cf55x25a1ryg6z6hl3lvzw-gettext-0.25.1/bin/msgfmt -o $file fr.po
file=`echo it | sed 's,.*/,,'`.gmo \
  && rm -f $file && /nix/store/1dax567dy7cf55x25a1ryg6z6hl3lvzw-gettext-0.25.1/bin/msgfmt -o $file it.po
file=`echo pl | sed 's,.*/,,'`.gmo \
  && rm -f $file && /nix/store/1dax567dy7cf55x25a1ryg6z6hl3lvzw-gettext-0.25.1/bin/msgfmt -o $file pl.po
file=`echo pt_BR | sed 's,.*/,,'`.gmo \
  && rm -f $file && /nix/store/1dax567dy7cf55x25a1ryg6z6hl3lvzw-gettext-0.25.1/bin/msgfmt -o $file pt_BR.po
file=`echo ru | sed 's,.*/,,'`.gmo \
  && rm -f $file && /nix/store/1dax567dy7cf55x25a1ryg6z6hl3lvzw-gettext-0.25.1/bin/msgfmt -o $file ru.po
file=`echo sv | sed 's,.*/,,'`.gmo \
  && rm -f $file && /nix/store/1dax567dy7cf55x25a1ryg6z6hl3lvzw-gettext-0.25.1/bin/msgfmt -o $file sv.po
make[2]: Leaving directory '/build/source/po'
Making all in src
make[2]: Entering directory '/build/source/src'
gcc -DHAVE_CONFIG_H -I. -I.. -DPACKAGE_LOCALE_DIR=\""/nix/store/vw5mhzjdss4n3lw6s9dg0yhnil4hn52h-udevil-0.4.4/share/locale"\" -DSYSCONFDIR=\""/nix/store/vw5mhzjdss4n3lw6s9dg0yhnil4hn52h-u>
udevil.c: In function 'command_monitor':
udevil.c:4891:21: error: passing argument 2 of 'signal' from incompatible pointer type [-Wincompatible-pointer-types]
 4891 |     signal(SIGTERM, command_monitor_finalize );
      |                     ^~~~~~~~~~~~~~~~~~~~~~~~
      |                     |
      |                     void (*)(void)
In file included from /nix/store/dj43clc5ff7jjnfmhbaj6q4q0h8kpfpm-glibc-2.40-66-dev/include/sys/wait.h:36,
                 from udevil.c:10:
/nix/store/dj43clc5ff7jjnfmhbaj6q4q0h8kpfpm-glibc-2.40-66-dev/include/signal.h:88:57: note: expected '__sighandler_t' {aka 'void (*)(int)'} but argument is of type 'void (*)(void)'
   88 | extern __sighandler_t signal (int __sig, __sighandler_t __handler)
      |                                          ~~~~~~~~~~~~~~~^~~~~~~~~
udevil.c:4798:6: note: 'command_monitor_finalize' declared here
 4798 | void command_monitor_finalize()
      |      ^~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/dj43clc5ff7jjnfmhbaj6q4q0h8kpfpm-glibc-2.40-66-dev/include/signal.h:72:16: note: '__sighandler_t' declared here
   72 | typedef void (*__sighandler_t) (int);
      |                ^~~~~~~~~~~~~~
udevil.c:4892:21: error: passing argument 2 of 'signal' from incompatible pointer type [-Wincompatible-pointer-types]
 4892 |     signal(SIGINT,  command_monitor_finalize );
      |                     ^~~~~~~~~~~~~~~~~~~~~~~~
      |                     |
      |                     void (*)(void)
/nix/store/dj43clc5ff7jjnfmhbaj6q4q0h8kpfpm-glibc-2.40-66-dev/include/signal.h:88:57: note: expected '__sighandler_t' {aka 'void (*)(int)'} but argument is of type 'void (*)(void)'
   88 | extern __sighandler_t signal (int __sig, __sighandler_t __handler)
      |                                          ~~~~~~~~~~~~~~~^~~~~~~~~
udevil.c:4798:6: note: 'command_monitor_finalize' declared here
 4798 | void command_monitor_finalize()
      |      ^~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/dj43clc5ff7jjnfmhbaj6q4q0h8kpfpm-glibc-2.40-66-dev/include/signal.h:72:16: note: '__sighandler_t' declared here
   72 | typedef void (*__sighandler_t) (int);
      |                ^~~~~~~~~~~~~~
udevil.c: In function 'main':
udevil.c:5035:22: error: passing argument 2 of 'signal' from incompatible pointer type [-Wincompatible-pointer-types]
 5035 |     signal( SIGTERM, command_interrupt );
      |                      ^~~~~~~~~~~~~~~~~
      |                      |
      |                      void (*)(void)
/nix/store/dj43clc5ff7jjnfmhbaj6q4q0h8kpfpm-glibc-2.40-66-dev/include/signal.h:88:57: note: expected '__sighandler_t' {aka 'void (*)(int)'} but argument is of type 'void (*)(void)'
   88 | extern __sighandler_t signal (int __sig, __sighandler_t __handler)
      |                                          ~~~~~~~~~~~~~~~^~~~~~~~~
udevil.c:4916:6: note: 'command_interrupt' declared here
 4916 | void command_interrupt()
      |      ^~~~~~~~~~~~~~~~~
/nix/store/dj43clc5ff7jjnfmhbaj6q4q0h8kpfpm-glibc-2.40-66-dev/include/signal.h:72:16: note: '__sighandler_t' declared here
   72 | typedef void (*__sighandler_t) (int);
      |                ^~~~~~~~~~~~~~
udevil.c:5036:22: error: passing argument 2 of 'signal' from incompatible pointer type [-Wincompatible-pointer-types]
 5036 |     signal( SIGINT,  command_interrupt );
      |                      ^~~~~~~~~~~~~~~~~
      |                      |
      |                      void (*)(void)
/nix/store/dj43clc5ff7jjnfmhbaj6q4q0h8kpfpm-glibc-2.40-66-dev/include/signal.h:88:57: note: expected '__sighandler_t' {aka 'void (*)(int)'} but argument is of type 'void (*)(void)'
   88 | extern __sighandler_t signal (int __sig, __sighandler_t __handler)
      |                                          ~~~~~~~~~~~~~~~^~~~~~~~~
udevil.c:4916:6: note: 'command_interrupt' declared here
 4916 | void command_interrupt()
      |      ^~~~~~~~~~~~~~~~~
/nix/store/dj43clc5ff7jjnfmhbaj6q4q0h8kpfpm-glibc-2.40-66-dev/include/signal.h:72:16: note: '__sighandler_t' declared here
   72 | typedef void (*__sighandler_t) (int);
      |                ^~~~~~~~~~~~~~
udevil.c:5037:22: error: passing argument 2 of 'signal' from incompatible pointer type [-Wincompatible-pointer-types]
 5037 |     signal( SIGHUP,  command_interrupt );
      |                      ^~~~~~~~~~~~~~~~~
      |                      |
      |                      void (*)(void)
/nix/store/dj43clc5ff7jjnfmhbaj6q4q0h8kpfpm-glibc-2.40-66-dev/include/signal.h:88:57: note: expected '__sighandler_t' {aka 'void (*)(int)'} but argument is of type 'void (*)(void)'
   88 | extern __sighandler_t signal (int __sig, __sighandler_t __handler)
      |                                          ~~~~~~~~~~~~~~~^~~~~~~~~
udevil.c:4916:6: note: 'command_interrupt' declared here
 4916 | void command_interrupt()
      |      ^~~~~~~~~~~~~~~~~
/nix/store/dj43clc5ff7jjnfmhbaj6q4q0h8kpfpm-glibc-2.40-66-dev/include/signal.h:72:16: note: '__sighandler_t' declared here
   72 | typedef void (*__sighandler_t) (int);
      |                ^~~~~~~~~~~~~~
udevil.c: In function 'restore_privileges':
udevil.c:625:5: warning: ignoring return value of 'seteuid' declared with attribute 'warn_unused_result' [-Wunused-result]
  625 |     seteuid( 0 );
      |     ^~~~~~~~~~~~
udevil.c:626:5: warning: ignoring return value of 'setegid' declared with attribute 'warn_unused_result' [-Wunused-result]
  626 |     setegid( orig_egid );
      |     ^~~~~~~~~~~~~~~~~~~~
udevil.c: In function 'create_auto_media':
udevil.c:2358:5: warning: ignoring return value of 'chown' declared with attribute 'warn_unused_result' [-Wunused-result]
 2358 |     chown( AUTO_MEDIA_DIR, 0, 0 );
      |     ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~
udevil.c:2360:5: warning: ignoring return value of 'chown' declared with attribute 'warn_unused_result' [-Wunused-result]
 2360 |     chown( auto_media, 0, 0 );
      |     ^~~~~~~~~~~~~~~~~~~~~~~~~
udevil.c:2387:9: warning: ignoring return value of 'chown' declared with attribute 'warn_unused_result' [-Wunused-result]
 2387 |         chown( auto_media, orig_ruid, 0 );
      |         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
udevil.c: In function 'umount_path':
udevil.c:2148:5: warning: ignoring return value of 'setreuid' declared with attribute 'warn_unused_result' [-Wunused-result]
 2148 |     setreuid( 0, -1 );  // mount needs real uid
      |     ^~~~~~~~~~~~~~~~~
udevil.c:2149:5: warning: ignoring return value of 'setregid' declared with attribute 'warn_unused_result' [-Wunused-result]
 2149 |     setregid( 0, -1 );
      |     ^~~~~~~~~~~~~~~~~
udevil.c:2170:5: warning: ignoring return value of 'setreuid' declared with attribute 'warn_unused_result' [-Wunused-result]
 2170 |     setreuid( orig_ruid, -1 );
      |     ^~~~~~~~~~~~~~~~~~~~~~~~~
udevil.c:2171:5: warning: ignoring return value of 'setregid' declared with attribute 'warn_unused_result' [-Wunused-result]
 2171 |     setregid( orig_rgid, -1 );
      |     ^~~~~~~~~~~~~~~~~~~~~~~~~
udevil.c: In function 'mount_knows':
udevil.c:2298:5: warning: ignoring return value of 'setreuid' declared with attribute 'warn_unused_result' [-Wunused-result]
 2298 |     setreuid( 0, -1 );  // mount needs real uid
      |     ^~~~~~~~~~~~~~~~~
udevil.c:2299:5: warning: ignoring return value of 'setregid' declared with attribute 'warn_unused_result' [-Wunused-result]
 2299 |     setregid( 0, -1 );
      |     ^~~~~~~~~~~~~~~~~
udevil.c:2312:5: warning: ignoring return value of 'setreuid' declared with attribute 'warn_unused_result' [-Wunused-result]
 2312 |     setreuid( orig_ruid, -1 );
      |     ^~~~~~~~~~~~~~~~~~~~~~~~~
udevil.c:2313:5: warning: ignoring return value of 'setregid' declared with attribute 'warn_unused_result' [-Wunused-result]
 2313 |     setregid( orig_rgid, -1 );
      |     ^~~~~~~~~~~~~~~~~~~~~~~~~
udevil.c: In function 'mount_device':
udevil.c:2219:9: warning: ignoring return value of 'setreuid' declared with attribute 'warn_unused_result' [-Wunused-result]
 2219 |         setreuid( 0, -1 );  // mount needs real uid
      |         ^~~~~~~~~~~~~~~~~
udevil.c:2220:9: warning: ignoring return value of 'setregid' declared with attribute 'warn_unused_result' [-Wunused-result]
 2220 |         setregid( 0, -1 );
      |         ^~~~~~~~~~~~~~~~~
udevil.c:2245:9: warning: ignoring return value of 'setreuid' declared with attribute 'warn_unused_result' [-Wunused-result]
 2245 |         setreuid( orig_ruid, -1 );
      |         ^~~~~~~~~~~~~~~~~~~~~~~~~
udevil.c:2246:9: warning: ignoring return value of 'setregid' declared with attribute 'warn_unused_result' [-Wunused-result]
 2246 |         setregid( orig_rgid, -1 );
      |         ^~~~~~~~~~~~~~~~~~~~~~~~~
udevil.c: In function 'exec_program':
udevil.c:2016:9: warning: ignoring return value of 'setreuid' declared with attribute 'warn_unused_result' [-Wunused-result]
 2016 |         setreuid( 0, -1 );  // mount needs real uid
      |         ^~~~~~~~~~~~~~~~~
udevil.c:2017:9: warning: ignoring return value of 'setregid' declared with attribute 'warn_unused_result' [-Wunused-result]
 2017 |         setregid( 0, -1 );
      |         ^~~~~~~~~~~~~~~~~
udevil.c:2035:9: warning: ignoring return value of 'setreuid' declared with attribute 'warn_unused_result' [-Wunused-result]
 2035 |         setreuid( orig_ruid, -1 );
      |         ^~~~~~~~~~~~~~~~~~~~~~~~~
udevil.c:2036:9: warning: ignoring return value of 'setregid' declared with attribute 'warn_unused_result' [-Wunused-result]
 2036 |         setregid( orig_rgid, -1 );
      |         ^~~~~~~~~~~~~~~~~~~~~~~~~
make[2]: *** [Makefile:485: udevil-udevil.o] Error 1
make[2]: Leaving directory '/build/source/src'
make[1]: *** [Makefile:428: all-recursive] Error 1
make[1]: Leaving directory '/build/source'
make: *** [Makefile:359: all] Error 2
```

### Additional context

_No response_

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.18.2-zen2, NixOS, 26.05 (Yarara), 26.05.20251229.39c715c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.94.0
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/qweered/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/qweered/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/qweered/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/qweered/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/qweered/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/azv639a070gjjjr2h0bld6kf30xxr65y-lix-2.94.0/share`
 - nixpkgs: `/nix/store/1jdj1k41dx3fglxpaw69ilrwygxpk2q7-source

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/475579
