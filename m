From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsCross.m68k.newlib
Date: Wed, 24 Jun 2026 09:13:16 +0000
Message-ID: <480211.c4787684168@nixpkgs.nixlore.dev>
In-Reply-To: <480211@nixpkgs.nixlore.dev>
References: <480211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/480211#issuecomment-4787684168
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is also triggered for `ppc-embedded`: `nix build github:NixOS/nixpkgs/567a49d1913ce81ac6e9582e3553dd90a955875f#pkgsCross.ppc-embedded.stdenv --verbose` yields:

```
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/lh14wq0g1jkhg01dgn20h5gzfrs9gmmv-newlib-4.5.0.20241231.tar.gz
source root is newlib-4.5.0.20241231
setting SOURCE_DATE_EPOCH to timestamp 1735695333 of file "newlib-4.5.0.20241231/ylwrap"
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/ycn40zsp8smsdq389c096k6gcmsjai1l-0001-newlib-Fix-mips-libgloss-support.patch
patching file libgloss/glue.h
patching file libgloss/kill.c
patching file libgloss/mips/cfe_mem.c
patching file libgloss/mips/cma101.c
patching file libgloss/mips/nullmon.c
patching file libgloss/mips/syscalls.c
patching file libgloss/mips/test.c
patching file libgloss/print.c
patching file libgloss/putnum.c
patching file libgloss/write.c
applying patch /nix/store/mq7fnh34122gzancwapir710qjh0j9md-0002-newlib-Fix-i386-libgloss-support.patch
patching file libgloss/i386/cygmon-gmon.c
patching file libgloss/i386/cygmon-gmon.c
patching file libgloss/i386/cygmon-gmon.c
patching file libgloss/i386/cygmon-gmon.c
patching file libgloss/i386/cygmon-gmon.c
patching file libgloss/i386/cygmon-gmon.c
patching file libgloss/i386/cygmon-salib.c
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Updating Autotools / GNU config script to a newer upstream version: ./config.sub
Updating Autotools / GNU config script to a newer upstream version: ./config.guess
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
...skipping...
make[4]: *** [Makefile:150: mvme-read.o] Error 1
../../.././libgloss/rs6000/mvme-print.c:44:19: error: implicit declaration of function '__outln' [-Wimplicit-function-declaration]
   44 |                   __outln (ptr, q);
      |                   ^~~~~~~
../../.././libgloss/rs6000/mvme-print.c:53:15: error: implicit declaration of function '__outstr' [-Wimplicit-function-declaration]
   53 |               __outstr (ptr, q);
      |               ^~~~~~~~
../../.././libgloss/rs6000/mvme-print.c: In function 'print':
../../.././libgloss/rs6000/mvme-print.c:66:1: warning: old-style function definition [-Wold-style-definition]
   66 | print (ptr)
      | ^~~~~
../../.././libgloss/rs6000/mbx-print.c: In function 'print':
../../.././libgloss/rs6000/mbx-print.c:20:1: warning: old-style function definition [-Wold-style-definition]
   20 | print (ptr)
      | ^~~~~
../../.././libgloss/rs6000/mbx-print.c:29:3: error: implicit declaration of function 'write' [-Wimplicit-function-declaration]
   29 |   write (1, ptr, p-ptr);
      |   ^~~~~
make[4]: *** [Makefile:150: mvme-print.o] Error 1
../../.././libgloss/rs6000/mbx-exit.c: In function '_exit':
../../.././libgloss/rs6000/mbx-exit.c:25:5: warning: function declared 'noreturn' has a 'return' statement
   25 |     return;
      |     ^~~~~~
make[4]: *** [Makefile:150: mbx-print.o] Error 1
make[4]: Leaving directory '/build/newlib-4.5.0.20241231/powerpc-none-eabi/libgloss/rs6000'
make[3]: *** [Makefile:9835: all-recursive] Error 1
make[3]: Leaving directory '/build/newlib-4.5.0.20241231/powerpc-none-eabi/libgloss'
make[2]: *** [Makefile:3158: all] Error 2
make[2]: Leaving directory '/build/newlib-4.5.0.20241231/powerpc-none-eabi/libgloss'
make[1]: *** [Makefile:9528: all-target-libgloss] Error 2
make[1]: Leaving directory '/build/newlib-4.5.0.20241231'
make: *** [Makefile:879: all] Error 2
```
