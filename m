From: "rseichter" <rseichter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: drawterm
Date: Wed, 15 Jul 2026 14:18:09 +0000
Message-ID: <542252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/542252
X-GitHub-Login: rseichter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

Run darwin-rebuild on macOS, observe linker failure.

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output
```console
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/nl2s7rn7jf3acqs9fk3vm2zqp1v02c7g-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: -j6 SHELL=/nix/store/5vmd3cqj6skjajg0yj9jl8dsddwp0700-bash-5.3p9/bin/bash CONF=osx-cocoa CC=clang
clang -Wall -Wno-missing-braces -ggdb -I. -I./include -I./kern -c -D_THREAD_SAFE  -O2 main.c
clang -Wall -Wno-missing-braces -ggdb -I. -I./include -I./kern -c -D_THREAD_SAFE  -O2 cpu.c
clang -Wall -Wno-missing-braces -ggdb -I. -I./include -I./kern -c -D_THREAD_SAFE  -O2 aan.c
clang -Wall -Wno-missing-braces -ggdb -I. -I./include -I./kern -c -D_THREAD_SAFE  -O2 secstore.c
clang -Wall -Wno-missing-braces -ggdb -I. -I./include -I./kern -c -D_THREAD_SAFE  -O2 latin1.c
clang -Wall -Wno-missing-braces -ggdb -I. -I./include -I./kern -c -D_THREAD_SAFE  -O2 posix-factotum.c
(cd kern; make)
(cd exportfs; make)
(cd libauth; make)
(cd libauthsrv; make)
make[1]: Entering directory '/nix/var/nix/builds/nix-17875-2244808688/source/kern'
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 alloc.c
make[1]: Entering directory '/nix/var/nix/builds/nix-17875-2244808688/source/libauth'
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 attr.c
make[1]: Entering directory '/nix/var/nix/builds/nix-17875-2244808688/source/exportfs'
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 exportfs.c
make[1]: Entering directory '/nix/var/nix/builds/nix-17875-2244808688/source/libauthsrv'
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 _asgetticket.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 _asrdresp.c
[1mattr.c:18:23: [0m[0;1;35mwarning: [0m[1madding 'int' to a string does not append to the string [-Wstring-plus-int][0m
   18 |                         fmtprint(fmt, first+[0;32m" %q?"[0m, a->name);[0m
      | [0;1;32m                                      ~~~~~^~~~~~~
[0m[1mattr.c:18:23: [0m[0;1;36mnote: [0muse array indexing to silence this warning[0m
[1mattr.c:22:23: [0m[0;1;35mwarning: [0m[1madding 'int' to a string does not append to the string [-Wstring-plus-int][0m
   22 |                         fmtprint(fmt, first+[0;32m" %q=%q"[0m, a->name, a->val);[0m
      | [0;1;32m                                      ~~~~~^~~~~~~~~
[0m[1mattr.c:22:23: [0m[0;1;36mnote: [0muse array indexing to silence this warning[0m
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 exportsrv.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 allocb.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 convA2M.c
2 warnings generated.
(cd libsec; make)
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 chan.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 io.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 auth_attr.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 auth_proxy.c
make[1]: Entering directory '/nix/var/nix/builds/nix-17875-2244808688/source/libsec'
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 aes.c
[1mio.c:12:13: [0m[0;1;35mwarning: [0m[1muse of GNU 'missing =' extension in designator [-Wgnu-designator][0m
   12 |         [Tversion]      Xversion,[0m
      | [0;1;32m                        ^
[0m      | [0;32m                        = 
[0m[1mio.c:13:10: [0m[0;1;35mwarning: [0m[1muse of GNU 'missing =' extension in designator [-Wgnu-designator][0m
   13 |         [Tauth] Xauth,[0m
      | [0;1;32m                ^
[0m      | [0;32m                = 
[0m[1mio.c:14:11: [0m[0;1;35mwarning: [0m[1muse of GNU 'missing =' extension in designator [-Wgnu-designator][0m
   14 |         [Tflush]        Xflush,[0m
      | [0;1;32m                        ^
[0m      | [0;32m                        = 
[0m[1mio.c:15:12: [0m[0;1;35mwarning: [0m[1muse of GNU 'missing =' extension in designator [-Wgnu-designator][0m
   15 |         [Tattach]       Xattach,[0m
      | [0;1;32m                        ^
[0m      | [0;32m                        = 
[0m[1mio.c:16:11: [0m[0;1;35mwarni[1mng: clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 auth_rpc.c
chan.c:[0m[1muse of GNU 'missing =' extension in designator [-Wgnu-designator][0m
1288:   10: [0m[0;1;35mwarning: [0m16 |         [Twalk]         Xwa[1mlk,[0m
      | [0;1;32m                        ^clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 convM2A.c

[0m      | [0;32m                        = 
[0mclang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 aesni.c
passing 'Chan *volatile *' (aka 'struct Chan *volatile *') to parameter of type 'Chan **' (aka 'struct Chan **') discards qualifiers [-Wincompatible-pointer-types-discards-qualifiers][1mio.c[0m:
17:11: [0m[0;1;35mwarning: [0m[1muse of GNU 'missing =' extension in designator [-Wgnu-designator][0m
   17 |         [Topen]         slave,[0m
      | [0;1;32m                        ^
[0m      | [0;32m                        = 
[0m 1288 |         [0;[1mclang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 data.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 aesCBC.c
34mif[0m(walk(&c, e.elems, e.neclang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 convM2PR.c
lems, nio.coar r libauth.a attr.o auth_attr.o auth_proxy.o auth_rpc.o 
:18:12: [0m[0;1;35mwarning: [0m[1muse of GNU 'missing =' extension in designator [-Wgnu-designator][0m
   18 |         [Tcreate]       Xcreate,[0m
      | [0;1;32m                        ^
[0m      | [0;32m                        = 
[0mmount, &e.nerror) < [0;32m0[0m){[0m
      | [0;1;32m                ^~
[0m[1mchan.c:861:13:[1mio.c:19:11: [0m[0;1;35mwarning: [0m[1muse of GNU 'missing =' extension in designator [-Wgnu-designator][0m
 [0m[0;1;36mnote: [0mpassing argument to parameter 'cp' here   [0m19
 |         [Tclunk]        Xclunk,[0m
      | [0;1;32m                        ^
[0m      | [0;32m                        = 
[0m  861 | walk(Chan **cp, [0;34mchar[0m[1m io.c*:*20n:a11: [0m[0;1;35mwarning: [0m[1mmes, [0;34mint[0m nnames, [0;34mint[0m nomount, [0;34mint[0m *nerror)[0m
      | [0;1;32m            ^
[0muse of GNU 'missing =' extension in designator [-Wgnu-designator][0m
   20 |         [Tread]         slave,[0m
      | [0;1;32m                        ^
[0m      | [0;32m                        = 
[0m[1mio.c:21:11: [0m[0;1;35mwarning: [0m[1muse of GNU 'missing =' extension in designator [-Wgnu-designator][0m
   21 |         [Twrite]        slave,[0m
      | [0;1;32m                        ^
[0m      | [0;32m                        = 
[0m[1mio.c:22:12: [0m[0;1;35mwarning: [0m[1muse of GNU 'missing =' extension in designator [-Wgnu-designator][0m
   22 |         [Tremove]       Xremove,[0m
      | [0;1;32m                        ^
[0m      | [0;32m                        = 
[0m[1mio.c:23:11: [0m[0;1;35mwarning: [0m[1muse of GNU 'missing =' extension in designator [-Wgnu-designator][0m
   23 |         [Tsta[1mtchan.c]: 1315        :X12s:t a[0mt[0;1;35m,warning: [0m[0m
[1m      passing 'Chan *volatile *' (aka 'struct Chan *volatile *') to parameter of type 'Chan **' (aka 'struct Chan **') discards qualifiers [-Wincompatible-pointer-types-discards-qualifiers]| [0m[0;1;32m
                        ^
[0m      | [0;32m                        = 
[0m[1mio.c:24:11: [0m[0;1;35mwarning:  [0m1315[1m | use of GNU 'missing =' extension in designator [-Wgnu-designator]        [0m        
        domoun   t24( | &        c[,T w&smt,a tn]i        lX)w;s[0mt
a      t| ,[0;1;32m[0m                                ^~

      [0m| [0;1;32m                        ^[1m
chan.c[0m:      793| :[0;32m16                        = :
 [0m[0m[0;1;36mnote: [0mpassing argument to parameter 'cp' here[0m
  793 | domount(Chan **cp, Mhead **mp, Path **path)[0m
      | [0;1;32m               ^
[0m[1mchan.c:1338:12: [0m[0;1;35mwarning: [0m[1mpassing 'Chan *volatile *' (aka 'struct Chan *volatile *') to parameter of type 'Chan **' (aka 'struct Chan **') discards qualifiers [-Wincompatible-pointer-types-discards-qualifiers][0m
 1338 |                         domount(&c, &m, &path);[0m
      | [0;1;32m                                ^~
[0m[1mchan.c:793:16: [0m[0;1;36mnote: [0mpassing argument to parameter 'cp' here[0m
  793 | domount(Chan **cp, Mhead **mp, Path **path)[0m
      | [0;1;32m               ^
[0m[1mchan.c:1338:20: [0m[0;1;35mwarning: [0m[1mpassing 'Path *volatile *' (aka 'struct Path *volatile *') to parameter of type 'Path **' (aka 'struct Path **') discards qualifiers [-Wincompatible-pointer-types-discards-qualifiers][0m
 1338 |                         domount(&c, &m, &path);[0m
      | [0;1;32m                                        ^~~~~
[0m[1mchan.c:793:39: [0m[0;1;36mnote: [0mpassing argument to parameter 'path' here[0m
  793 | domount(Chan **cp, Mhead **mp, Path **path)[0m
      | [0;1;32m                                      ^
[0m[1mchan.c:1411:11: [0m[0;1;35mwarning: [0m[1mpassing 'Chan *volatile *' (aka 'struct Chan *volatile *') to parameter of type 'Chan **' (aka 'struct Chan **') discards qualifiers [-Wincompatible-pointer-types-discards-qualifiers][0m
 1411 |                 [0;34mif[0m(walk(&c, e.elems+e.nelems-[0;32m1[0m, [0;32m1[0m, nomount, nil) == [0;32m0[0m){[0m
      | [0;1;32m                        ^~
[0m[1mchan.c:861:13: [0m[0;1;36mnote: [0mpassing argument to parameter 'cp' here[0m
  861 | walk(Chan **cp, [0;34mchar[0m **names, [0;34mint[0m nnames, [0;34mint[0m nomount, [0;34mint[0m *nerror)[0m
      | [0;1;32m            ^
[0m[1mchan.c:1461:29: [0m[0;1;35mwarning: [0m[1mpassing 'Chan *volatile *' (aka 'struct Chan *volatile *') to parameter of type 'Chan **' (aka 'struct Chan **') discards qualifiers [-Wincompatible-pointer-types-discards-qualifiers][0m
 1461 |                         [0;34mif[0m(!nomount && findmount(&cnew, &m, c->type, c->dev, c->qid))[0m
      | [0;1;32m                                                 ^~~~~
[0m[1mchan.c:758:18: [0m[0;1;36mnote: [0mpassing argument to parameter 'cp' here[0m
  758 | findmount(Chan **cp, Mhead **mp, [0;34mint[0m type, [0;34mint[0m dev, Qid qid)[0m
      | [0;1;32m                 ^
[0m[1mchan.c:1499:11: [0m[0;1;35mwarning: [0m[1mpassing 'Chan *volatile *' (aka 'struct Chan *volatile *') to parameter of type 'Chan **' (aka 'struct Chan **') discards qualifiers [-Wincompatible-pointer-types-discards-qualifiers][0m
 1499 |                 [0;34mif[0m(walk(&c, e.elems+e.nelems-[0;32m1[0m, [0;32m1[0m, nomount, nil) < [0;32m0[0m){[0m
      | [0;1;32m                        ^~
[0m[1mchan.c:861:13: [0m[0;1;36mnote: [0mpassing argument to parameter 'cp' here[0m
  861 | walk(Chan **cp, [0;34mchar[0m **names, [0;34mint[0m nnames, [0;34mint[0m nomount, [0;34mint[0m *nerror)[0m
      | [0;1;32m            ^
[0m[1mchan.c:1542:8: [0m[0;1;35mwarning: [0m[1muse of GNU 'missing =' extension in designator [-Wgnu-designator][0m
 1542 |         [[0;32m'/'[0m]   [0;32m1[0m,[0m
      | [0;1;32m                ^
[0m      | [0;32m                = 
[0m[1mchan.c:1543:9: [0m[0;1;35mwarning: [0m[1muse of GNU 'missing =' extension in designator [-Wgnu-designator][0m
 1543 |         [[0;32m0x7f[0m]  [0;32m1[0m,[0m
      | [0;1;32m                ^
[0m      | [0;32m                = 
[0mar: [0;1;35mwarning: [0mcreating libauth.a
ranlib libauth.a
make[1]: Leaving directory '/nix/var/nix/builds/nix-17875-2244808688/source/libauth'
(cd libmp; make)
make[1]: Entering directory '/nix/var/nix/builds/nix-17875-2244808688/source/libmp'
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 betomp.c
13 warnings generated.
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 dev.c
ar r libexportfs.a exportfs.o exportsrv.o io.o 
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 convM2T.c
ar: [0;1;35mwarning: [0mcreating libexportfs.a
ranlib libexportfs.a
make[1]: Leaving directory '/nix/var/nix/builds/nix-17875-2244808688/source/exportfs'
(cd libmemdraw; make)
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 aes_gcm.c
make[1]: Entering directory '/nix/var/nix/builds/nix-17875-2244808688/source/libmemdraw'
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 alloc.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 cnfield.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 convM2TR.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 convPR2M.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 arc.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 devaudio.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 crt.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 poly1305.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 convT2M.c
9 warnings generated.
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 cload.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 devaudio-none.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 devcmd.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 cmap.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 gmfield.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 convTR2M.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 cread.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 chacha.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 devcons.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 nvcsum.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 letomp.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 defont.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 draw.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 passtokey.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 ellipse.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 mpadd.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 chachablock.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 readcons.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 mpaux.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 devdraw.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 ccpoly.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 _asgetpakkey.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 fillpoly.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 des.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 mpcmp.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 _asgetresp.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 mpdigdiv.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 _asrequest.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 mpdiv.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 des3CBC.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 authpak.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 hwdraw.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 mpexp.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 desmodes.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 line.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 mpextendedgcd.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 ecc.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 form1.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 load.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 mpfactorial.c
ar r libauthsrv.a _asgetticket.o _asrdresp.o convA2M.o convM2A.o convM2PR.o convM2T.o convM2TR.o convPR2M.o convT2M.o convTR2M.o nvcsum.o passtokey.o readcons.o _asgetpakkey.o _asgetresp.o _asrequest.o authpak.o form1.o 
ar: [0;1;35mwarning: [0mcreating libauthsrv.a
ranlib libauthsrv.a
make[1]: Leaving directory '/nix/var/nix/builds/nix-17875-2244808688/source/libauthsrv'
(cd libmemlayer; make)
make[1]: Entering directory '/nix/var/nix/builds/nix-17875-2244808688/source/libmemlayer'
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 draw.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 warp.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 mpfield.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 jacobian.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 lalloc.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 mpfmt.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 secp256k1.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 layerop.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 ldelete.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 secp256r1.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 lhide.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 line.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 openmemsubfont.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 mpinvert.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 secp384r1.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 mpleft.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 poly.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 read.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 load.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 curve25519.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 string.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 mplogic.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 subfont.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 unload.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 lorigin.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 devenv.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 mpmod.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 write.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 warp.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 lsetrefresh.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 mpmodop.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 devfs-posix.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 curve25519_dh.c
[1mwarp.c:354:20: [0m[0;1;35mwarning: [0m[1m'&' within '^' [-Wbitwise-op-parentheses][0m
  354 |         p[[0;32m0[0m] = (p[[0;32m0[0m] ^ m) & mask ^ p[[0;32m0[0m];[0m
      | [0;1;32m               ~~~~~~~~~~~^~~~~~ ~
[0m[1mwarp.c:354:20: [0m[0;1;36mnote: [0mplace parentheses around the '&' expression to silence this warning[0m
  354 |         p[[0;32m0[0m] = (p[[0;32m0[0m] ^ m) & mask ^ p[[0;32m0[0m];[0m
      | [0;1;32m                          ^
[0m      | [0;32m               (                )
[0m[1mwarp.c:377:20: [0m[0;1;35mwarning: [0m[1m'&' within '^' [-Wbitwise-op-parentheses][0m
  377 |         p[[0;32m0[0m] = (p[[0;32m0[0m] ^ m) & mask ^ p[[0;32m0[0m];[0m
      | [0;1;32m               ~~~~~~~~~~~^~~~~~ ~
[0m[1mwarp.c:377:20: [0m[0;1;36mnote: [0mplace parentheses around the '&' expression to silence this warning[0m
  377 |         p[[0;32m0[0m] = (p[[0;32m0[0m] ^ m) &(cd libdraw; make)
 mask ^ p[[0;32m0[0m];[0m
      | [0;1;32m                          ^
[0m      | [0;32m               (                )
[0mclang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 ltofront.c
[1mwarp.c:400:20: [0m[0;1;35mwarning: [0m[1m'&' within '^' [-Wbitwise-op-parentheses][0m
  400 |         p[[0;32m0[0m] = (p[[0;32m0[0m] ^ m) & mask ^ p[[0;32m0[0m];[0m
      | [0;1;32m               ~~~~~~~~~~~^~~~~~ ~
[0m[1mwarp.c:400:20: [0m[0;1;36mnote: [0mplace parentheses around the '&' expression to silence this warning[0m
  400 |         p[[0;32m0[0m] = (p[[0;32m0[0m] ^ m) & mask ^ p[[0;32m0[0m];[0m
      | [0;1;32m                          ^
[0m      | [0;32m               (                )
[0m[1mwarp.c:613:15: [0m[0;1;35mwarning: [0m[1m'&' within '^' [-Wbitwise-op-parentheses][0m
  613 |         v = (ov ^ v) & mask ^ ov;       [0;33m/* ≡ (ov &~ mask) | (v & mask) */[0m
      | [0;1;32m            ~~~~~~~~~^~~~~~ ~
[0m[1mwarp.c:613:15: [0m[0;1;36mnote: [0mplace parentheses around the '&' expression to silence this warning[0m
  613 |         v = (ov ^ v) & mask ^ ov;       [0;33m/* ≡ (ov &~ mask) | (v & mask) */[0m
      | [0;1;32m                     ^
[0m      | [0;32m            (              )
[0mmake[1]: Entering directory '/nix/var/nix/builds/nix-17875-2244808688/source/libdraw'
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 alloc.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 mpmul.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 genrandom.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 devip.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 ltorear.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 fastrand.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 mpnrand.c
4 warnings generated.
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 arith.c
ar r libmemdraw.a alloc.o arc.o cload.o cmap.o cread.o defont.o draw.o ellipse.o fillpoly.o hwdraw.o line.o load.o openmemsubfont.o poly.o read.o string.o subfont.o unload.o write.o warp.o
ar: [0;1;35mwarning: [0mcreating libmemdraw.a
ranlib libmemdraw.a
make[1]: Leaving directory '/nix/var/nix/builds/nix-17875-2244808688/source/libmemdraw'
(cd gui-cocoa; make)
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 unload.c
make[1]: Entering directory '/nix/var/nix/builds/nix-17875-2244808688/source/gui-cocoa'
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 devip-posix.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 mprand.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 -fobjc-arc screen.m
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 nfastrand.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 badrect.c
ar r libmemlayer.a draw.o warp.o lalloc.o layerop.o ldelete.o lhide.o line.o load.o lorigin.o lsetrefresh.o ltofront.o ltorear.o unload.o
ar: [0;1;35mwarning: [0mcreating libmemlayer.a
ranlib libmemlayer.a
make[1]: Leaving directory '/nix/var/nix/builds/nix-17875-2244808688/source/libmemlayer'
(cd libc; make)
make[1]: Entering directory '/nix/var/nix/builds/nix-17875-2244808688/source/libc'
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 atexit.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 mpright.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 bytesperline.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 prng.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 devkbd.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 charstod.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 hmac.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 chan.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 mpsel.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 devlfd-posix.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 cleanname.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 hkdf.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 defont.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 mpsub.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 devmnt.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 convD2M.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 pbkdf2.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 mptobe.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 drawrepl.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 convM2D.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 mptober.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 fmt.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 rsaalloc.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 devmouse.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 convM2S.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 mptoi.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 icossin.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 rsadecrypt.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 devpipe.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 mptole.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 icossin2.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 convS2M.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 rsaencrypt.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 devroot.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 mptolel.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 rectclip.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 dh.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 ctime.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 mptoui.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 rgb.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 devssl.c
ar r libgui.a screen.o
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 crypt.c
ar: [0;1;35mwarning: [0mcreating libgui.a
ranlib libgui.a
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 rc4.c
make[1]: Leaving directory '/nix/var/nix/builds/nix-17875-2244808688/source/gui-cocoa'
(cd libip; make)
make[1]: Entering directory '/nix/var/nix/builds/nix-17875-2244808688/source/libip'
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 eipfmt.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 mptouv.c
[1mdevssl.c:114:11: [0m[0;1;35mwarning: [0m[1muse of GNU 'missing =' extension in designator [-Wgnu-designator][0m
  114 | [Qclonus]       [0;32m"clone"[0m,[0m
      | [0;1;32m                ^
[0m      | [0;32m                = 
[0m[1mdevssl.c:115:10: [0m[0;1;35mwarning: [0m[1muse of GNU 'missing =' extension in designator [-Wgnu-designator][0m
  115 | [Qdata]         [0;32m"data"[0m,[0m
      | [0;1;32m                ^
[0m      | [0;32m                = 
[0m[1mdevssl.c:116:9: [0m[0;1;35mwarning: [0m[1muse of GNU 'missing =' extension in designator [-Wgnu-designator][0m
  116 | [Qctl]          [0;32m"ctl"[0m,[0m
      | [0;1;32m                ^
[0m      | [0;32m                = 
[0m[1mdevssl.c:117:13: [0m[0;1;35mwarning: [0m[1muse of GNU 'missing =' extension in designator [-Wgnu-designator][0m
  117 | [Qsecretin]     [0;32m"secretin"[0m,[0m
      | [0;1;32m                ^
[0m      | [0;32m                = 
[0m[1mdevssl.c:118:14: [0m[0;1;35mwarning: [0m[1muse of GNU 'missing =' extension in designator [-Wgnu-designator][0m
  118 | [Qsecretout]    [0;32m"secretout"[0m,[0m
      | [0;1;32m                ^
[0m      | [0;32m                = 
[0m[1mdevssl.c:119:12: [0m[0;1;35mwarning: [0m[1muse of GNU 'missing =' extension in designator [-Wgnu-designator][0m
  119 | [Qencalgs]      [0;32m"encalgs"[0m,[0m
      | [0;1;32m                ^
[0m      | [0;32m                = 
[0m[1mdevssl.c:120:13: [0m[0;1;35mwarning: [0m[1muse of GNU 'missing =' extension in designator [-Wgnu-designator][0m
  120 | [Qhashalgs]     [0;32m"hashalgs"[0m,[0m
      | [0;1;32m                ^
[0m      | [0;32m                = 
[0mclang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 warp.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 dial.c
[1meipfmt.c:12:8: [0m[0;1;35mwarning: [0m[1muse of GNU 'missing =' extension in designator [-Wgnu-designator][0m
   12 | [[0;32m0x00[0m] [0;32m0[0m | Isprefix,[0m
      | [0;1;32m       ^
[0m      | [0;32m       = 
[0m[1meipfmt.c:13:8: [0m[0;1;35mwarning: [0m[1muse of GNU 'missing =' extension in designator [-Wgnu-designator][0m
   13 | [[0;32m0x80[0m] [0;32m1[0m | Isprefix,[0m
      | [0;1;32m       ^
[0m      | [0;32m       = 
[0m[1meipfmt.c:14:8: [0m[0;1;35mwarning: [0m[1muse of GNU 'missing =' extension in designator [-Wgnu-designator][0m
   14 | [[0;32m0xC0[0m] [0;32m2[0m | Isprefix,[0m
      | [0;1;32m       ^
[0m      | [0;32m       = 
[0m[1meipfmt.c:15:8: [0m[0;1;35mwarning: [0m[1muse of GNU 'missing =' extension in designator [-Wgnu-designator][0m
   15 | [[0;32m0xE0[0m] [0;32m3[0m | Isprefix,[0m
      | [0;1;32m       ^
[0m      | [0;32m       = 
[0m[1meipfmt.c:16:8: [0m[0;1;35mwarning: [0m[1muse of GNU 'missing =' extension in designator [-Wgnu-designator][0m
   16 | [[0;32m0xF0[0m] [0;32m4[0m | Isprefix,[0m
      | [0;1;32m       ^
[0m      | [0;32m       = 
[0m[1meipfmt.c:17:8: [0m[0;1;35mwarning: [0m[1muse of GNU 'missing =' extension in designator [-Wgnu-designator][0m
   17 | [[0;32m0xF8[0m] [0;32m5[0m | Isprefix,[0m
      | [0;1;32m       ^
[0m      | [0;32m       = 
[0m[1meipfmt.c:18:8: [0m[0;1;35mwarning: [0m[1muse of GNU 'missing =' extension in designator [-Wgnu-designator][0m
   18 | [[0;32m0xFC[0m] [0;32m6[0m | Isprefix,[0m
      | [0;1;32m       ^
[0m      | [0;32m       = 
[0m[1meipfmt.c:19:8: [0m[0;1;35mwarning: [0m[1muse of GNU 'missing =' extension in designator [-Wgnu-designator][0m
   19 | [[0;32m0xFE[0m] [0;32m7[0m | Isprefix,[0m
      | [0;1;32m       ^
[0m      | [0;32m       = 
[0m[1meipfmt.c:20:8: [0m[0;1;35mwarning: [0m[1muse of GNU 'missing =' extension in designator [-Wgnu-designator][0m
   20 | [[0;32m0xFF[0m] [0;32m8[0m | Isprefix,[0m
      | [0;1;32m       ^
[0m      | [0;32m       = 
[0mclang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 md5.c
9 warnings generated.
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 parseip.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 mptov.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 mkwarp.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 dirfstat.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 mpvecadd.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 md5block.c
7 warnings generated.
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 classmask.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 devtls.c
ar r libdraw.a alloc.o arith.o badrect.o bytesperline.o chan.o defont.o drawrepl.o fmt.o icossin.o icossin2.o rectclip.o rgb.o warp.o mkwarp.o
ar: [0;1;35mwarning: [0mcreating libdraw.a
ranlib libdraw.a
make[1]: Leaving directory '/nix/var/nix/builds/nix-17875-2244808688/source/libdraw'
(cd posix-port; make)
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 dirfwstat.c
make[1]: Entering directory '/nix/var/nix/builds/nix-17875-2244808688/source/posix-port'
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 getcallerpc.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 mpveccmp.c
[1mdevtls.c:261:12: [0m[0;1;35mwarning: [0m[1muse of GNU 'missing =' extension in designator [-Wgnu-designator][0m
  261 | [Qclonus]               [0;32m"clone"[0m,[0m
      | [0;1;32m                        ^
[0m      | [0;32m                        = 
[0m[1mdevtls.c:262:12: [0m[0;1;35mwarning: [0m[1muse of GNU 'missing =' extension in designator [-Wgnu-designator][0m
  262 | [Qencalgs]      [0;32m"encalgs"[0m,[0m
      | [0;1;32m                ^
[0m      | [0;32m                = 
[0m[1mdevtls.c:263:13: [0m[0;1;35mwarning: [0m[1muse of GNU 'missing =' extension in designator [-Wgnu-designator][0m
  263 | [Qhashalgs]     [0;32m"hashalgs"[0m,[0m
      | [0;1;32m                ^
[0m      | [0;32m                = 
[0m[1mdevtls.c:264:10: [0m[0;1;35mwarning: [0m[1muse of GNU 'missing =' extension in designator [-Wgnu-designator][0m
  264 | [Qdata]         [0;32m"data"[0m,[0m
      | [0;1;32m                ^
[0m      | [0;32m                = 
[0m[1mdevtls.c:265:9: [0m[0;1;35mwarning: [0m[1muse of GNU 'missing =' extension in designator [-Wgnu-designator][0m
  265 | [Qctl]          [0;32m"ctl"[0m,[0m
      | [0;1;32m                ^
[0m      | [0;32m                = 
[0m[1mdevtls.c:266:10: [0m[0;1;35mwarning: [0m[1muse of GNU 'missing =' extension in designator [-Wgnu-designator][0m
  266 | [Qhand]         [0;32m"hand"[0m,[0m
      | [0;1;32m                ^
[0m      | [0;32m                = 
[0m[1mdevtls.c:267:12: [0m[0;1;35mwarning: [0m[1muse of GNU 'missing =' extension in designator [-Wgnu-designator][0m
  267 | [Qstatus]               [0;32m"status"[0m,[0m
      | [0;1;32m                        ^
[0m      | [0;32m                        = 
[0m[1mdevtls.c:268:11: [0m[0;1;35mwarning: [0m[1muse of GNU 'missing =' extension in designator [-Wgnu-designator][0m
  268 | [Qstats]                [0;32m"stats"[0m,[0m
      | [0;1;32m                        ^
[0m      | [0;32m                        = 
[0mclang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 bo.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 sha1.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 tas.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 dirmodefmt.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 mpvecdigmuladd.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 ipaux.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 sha2_128.c
ar r ../libmachdep.a getcallerpc.o tas.o 
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 dirstat.c
ar: [0;1;35mwarning: [0mcreating ../libmachdep.a
ranlib ../libmachdep.a
make[1]: Leaving directory '/nix/var/nix/builds/nix-17875-2244808688/source/posix-port'
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 dirwstat.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 mpvecsub.c
ar r libip.a eipfmt.o parseip.o classmask.o bo.o ipaux.o 
8 warnings generated.
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 devtab.c
ar: [0;1;35mwarning: [0mcreating libip.a
ranlib libip.a
make[1]: Leaving directory '/nix/var/nix/builds/nix-17875-2244808688/source/libip'
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 dofmt.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 dorfmt.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 sha2_64.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 encodefmt.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 mpvectscmp.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 error.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 fcallfmt.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 parse.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 fltfmt.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 strtomp.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 sha1block.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 fmt.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 fmtfd.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 pgrp.c
ar r libmp.a betomp.o cnfield.o crt.o gmfield.o letomp.o mpadd.o mpaux.o mpcmp.o mpdigdiv.o mpdiv.o mpexp.o mpextendedgcd.o mpfactorial.o mpfield.o mpfmt.o mpinvert.o mpleft.o mplogic.o mpmod.o mpmodop.o mpmul.o mpnrand.o mprand.o mpright.o mpsel.o mpsub.o mptobe.o mptober.o mptoi.o mptole.o mptolel.o mptoui.o mptouv.o mptov.o mpvecadd.o mpveccmp.o mpvecdigmuladd.o mpvecsub.o mpvectscmp.o strtomp.o
ar: [0;1;35mwarning: [0mcreating libmp.a
ranlib libmp.a
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 fmtfdflush.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 fmtlock.c
make[1]: Leaving directory '/nix/var/nix/builds/nix-17875-2244808688/source/libmp'
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 fmtprint.c
[1mpgrp.c:183:6: [0m[0;1;35mwarning: [0m[1munused variable 'i' [-Wunused-variable][0m
  183 |         [0;34mint[0m i;[0m
      | [0;1;32m            ^
[0m[1mpgrp.c:184:8: [0m[0;1;35mwarning: [0m[1munused variable 'c' [-Wunused-variable][0m
  184 |         Chan *c;[0m
      | [0;1;32m              ^
[0mclang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 fmtquote.c
2 warnings generated.
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 procinit.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 sha2block128.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 fmtrune.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 fmtstr.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 fmtvprint.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 rwlock.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 fprint.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 getenv.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 getfields.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 lock.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 sleep.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 mallocz.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 nan64.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 netmkaddr.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 nsec.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 stub.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 pow10.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 pushssl.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 pushtls.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 read9pmsg.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 sysfile.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 readn.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 rune.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 runefmtstr.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 runeseprint.c
[1msysfile.c:210:15: [0m[0;1;35mwarning: [0m[1mvariable 'len' is uninitialized when used here [-Wuninitialized][0m
  210 |         snprint(buf, len, [0;32m"%s"[0m, chanpath(c));[0m
      | [0;1;32m                     ^~~
[0m[1msysfile.c:207:10: [0m[0;1;36mnote: [0minitialize the variable 'len' to silence this warning[0m
  207 |         uint len;[0m
      | [0;1;32m                ^
[0m      | [0;32m                 = 0
[0mclang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 runesmprint.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 runesnprint.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 runesprint.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 sha2block64.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 runestrchr.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 runestrlen.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 runestrstr.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 runetype.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 runevseprint.c
1 warning generated.
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 qio.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 runevsmprint.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 runevsnprint.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 seprint.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 smprint.c
[1mqio.c:773:30: [0m[0;1;35mwarning: [0m[1m'&&' within '||' [-Wlogical-op-parentheses][0m
  773 |                         [0;34mif[0m(q->eof >= [0;32m3[0m || *q->err && strcmp(q->err, Ehungup) != [0;32m0[0m)[0m
      | [0;1;32m                                       ~~ ~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
[0m[1mqio.c:773:30: [0m[0;1;36mnote: [0mplace parentheses around the '&&' expression to silence this warning[0m
  773 |                         [0;34mif[0m(q->eof >= [0;32m3[0m || *q->err && strcmp(q->err, Ehungup) != [0;32m0[0m)[0m
      | [0;1;32m                                                  ^                              
[0m      | [0;32m                                          (                                      )
[0mclang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 snprint.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 qlock.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 sprint.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 strecpy.c
1 warning generated.
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 term.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 strtod.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 waserror.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 tlshand.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 strtoll.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 sysfatal.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 posix.c
[1mtlshand.c:336:9: [0m[0;1;35mwarning: [0m[1muse of GNU 'missing =' extension in designator [-Wgnu-designator][0m
  336 |         [[0;32m0x01[0m]  {md5,           MD5dlen},[0m
      | [0;1;32m                ^
[0m      | [0;32m                = 
[0m[1mtlshand.c:337:9: [0m[0;1;35mwarning: [0m[1muse of GNU 'missing =' extension in designator [-Wgnu-designator][0m
  337 |         [[0;32m0x02[0m]  {sha1,          SHA1dlen},[0m
      | [0;1;32m                ^
[0m      | [0;32m                = 
[0m[1mtlshand.c:338:9: [0m[0;1;35mwarning: [0m[1muse of GNU 'missing =' extension in designator [-Wgnu-designator][0m
  338 |         [[0;32m0x03[0m]  {sha2_224,      SHA2_224dlen},[0m
      | [0;1;32m                ^
[0m      | [0;32m                = 
[0m[1mtlshand.c:339:9: [0m[0;1;35mwarning: [0m[1muse of GNU 'missing =' extension in designator [-Wgnu-designator][0m
  339 |         [[0;32m0x04[0m]  {sha2_256,      SHA2_256dlen},[0m
      | [0;1;32m                ^
[0m      | [0;32m                = 
[0m[1mtlshand.c:340:9: [0m[0;1;35mwarning: [0m[1muse of GNU 'missing =' extension in designator [-Wgnu-designator][0m
  340 |         [[0;32m0x05[0m]  {sha2_384,      SHA2_384dlen},[0m
      | [0;1;32m                ^
[0m      | [0;32m                = 
[0m[1mtlshand.c:341:9: [0m[0;1;35mwarning: [0m[1muse of GNU 'missing =' extension in designator [-Wgnu-designator][0m
  341 |         [[0;32m0x06[0m]  {sha2_512,      SHA2_512dlen},[0m
      | [0;1;32m                ^
[0m      | [0;32m                = 
[0m[1mtlshand.c:2948:1: [0m[0;1;35mwarning: [0m[1munused function 'put32' [-Wunused-function][0m
 2948 | put32(uchar *p, u32int x)[0m
      | [0;1;32m^~~~~
[0mclang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 time.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 tokenize.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 truerand.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 u16.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 u32.c
ar r libkern.a alloc.o allocb.o chan.o data.o dev.o devaudio.o devaudio-none.o devcmd.o devcons.o devdraw.o devenv.o devfs-posix.o devip.o devip-posix.o devkbd.o devlfd-posix.o devmnt.o devmouse.o devpipe.o devroot.o devssl.o devtls.o devtab.o error.o parse.o pgrp.o procinit.o rwlock.o sleep.o stub.o sysfile.o qio.o qlock.o term.o waserror.o posix.o
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 u64.c
ar: [0;1;35mwarning: [0mcreating libkern.a
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 utfecpy.c
ranlib libkern.a
make[1]: Leaving directory '/nix/var/nix/builds/nix-17875-2244808688/source/kern'
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 utflen.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 utfnlen.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 utfrrune.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 utfrune.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 utfutf.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 vfprint.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 vseprint.c
7 warnings generated.
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 vsmprint.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 x509.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 vsnprint.c
clang -Wall -Wno-missing-braces -ggdb -I.. -I../include -I../kern -c -D_THREAD_SAFE  -O2 tsmemcmp.c
ar r libc.a atexit.o charstod.o cleanname.o convD2M.o convM2D.o convM2S.o convS2M.o ctime.o crypt.o dial.o dirfstat.o dirfwstat.o dirmodefmt.o dirstat.o dirwstat.o dofmt.o dorfmt.o encodefmt.o fcallfmt.o fltfmt.o fmt.o fmtfd.o fmtfdflush.o fmtlock.o fmtprint.o fmtquote.o fmtrune.o fmtstr.o fmtvprint.o fprint.o getenv.o getfields.o lock.o mallocz.o nan64.o netmkaddr.o nsec.o pow10.o pushssl.o pushtls.o read9pmsg.o readn.o rune.o runefmtstr.o runeseprint.o runesmprint.o runesnprint.o runesprint.o runestrchr.o runestrlen.o runestrstr.o runetype.o runevseprint.o runevsmprint.o runevsnprint.o seprint.o smprint.o snprint.o sprint.o strecpy.o strtod.o strtoll.o sysfatal.o time.o tokenize.o truerand.o u16.o u32.o u64.o utfecpy.o utflen.o utfnlen.o utfrrune.o utfrune.o utfutf.o vfprint.o vseprint.o vsmprint.o vsnprint.o
ar: [0;1;35mwarning: [0mcreating libc.a
ranlib libc.a
make[1]: Leaving directory '/nix/var/nix/builds/nix-17875-2244808688/source/libc'
ar r libsec.a aes.o aesni.o aesCBC.o aes_gcm.o poly1305.o chacha.o chachablock.o ccpoly.o des.o des3CBC.o desmodes.o ecc.o jacobian.o secp256k1.o secp256r1.o secp384r1.o curve25519.o curve25519_dh.o genrandom.o fastrand.o nfastrand.o prng.o hmac.o hkdf.o pbkdf2.o rsaalloc.o rsadecrypt.o rsaencrypt.o dh.o rc4.o md5.o md5block.o sha1.o sha2_128.o sha2_64.o sha1block.o sha2block128.o sha2block64.o tlshand.o x509.o tsmemcmp.o 
ar: [0;1;35mwarning: [0mcreating libsec.a
ranlib libsec.a
make[1]: Leaving directory '/nix/var/nix/builds/nix-17875-2244808688/source/libsec'
clang  -o drawterm main.o cpu.o aan.o secstore.o latin1.o posix-factotum.o   kern/libkern.a exportfs/libexportfs.a libauth/libauth.a libauthsrv/libauthsrv.a libsec/libsec.a libmp/libmp.a libmemdraw/libmemdraw.a libmemlayer/libmemlayer.a libdraw/libdraw.a gui-cocoa/libgui.a libc/libc.a libip/libip.a  kern/libkern.a exportfs/libexportfs.a libauth/libauth.a libauthsrv/libauthsrv.a libsec/libsec.a libmp/libmp.a libmemdraw/libmemdraw.a libmemlayer/libmemlayer.a libdraw/libdraw.a gui-cocoa/libgui.a libc/libc.a libip/libip.a  kern/libkern.a exportfs/libexportfs.a libauth/libauth.a libauthsrv/libauthsrv.a libsec/libsec.a libmp/libmp.a libmemdraw/libmemdraw.a libmemlayer/libmemlayer.a libdraw/libdraw.a gui-cocoa/libgui.a libc/libc.a libip/libip.a  libmachdep.a -ggdb -framework Cocoa -framework Metal -framework QuartzCore
/nix/store/pnd38c1w69ajjfmpsajbz7i72jd2i62v-cctools-binutils-darwin-wrapper-1010.6/bin/ld: line 292: 19693 Trace/BPT trap: 5          /nix/store/zhb8xrwn0mp0xk3argfbh8w73c4cipqs-cctools-binutils-darwin-1010.6/bin/ld "@$responseFile"
clang: [0;1;31merror: [0m[1mlinker command failed with exit code 133 (use -v to see invocation)[0m
make: *** [Makefile:33: drawterm] Error 1
```
### Additional context

_No response_

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.5.0, macOS 26.5.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `/nix/store/swsq9fz5xzbzqd2864z9k0xkq009cpg6-source`

### Notify maintainers

@majiru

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
GitHub: https://github.com/NixOS/nixpkgs/issues/542252
