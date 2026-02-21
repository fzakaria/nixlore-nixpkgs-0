From: "jajpater" <jajpater@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sc: (2024-08-15) fails to build on nixos-unstable (modern GCC/glibc)
Date: Sat, 21 Feb 2026 20:16:54 +0000
Message-ID: <492855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/492855
X-GitHub-Login: jajpater
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

`pkgs.sc` fails to build on nixos-unstable with a modern toolchain (glibc 2.42 / recent GCC).

This blocked my Home Manager switch because `sc` is in `home.packages`.

### Steps to reproduce

- Add `pkgs.sc` to Home Manager or build directly.
- Build on recent nixos-unstable.

Example:
```bash
nix build --impure --no-link --expr 'let flake = builtins.getFlake (toString ./.); in flake.homeConfigurations.<name>.pkgs.sc'
```
Or directly:
```bash
nix-shell -p sc
```
### Expected behaviour

`pkgs.sc` should build successfully on current nixos-unstable.

### Screenshots

## Actual result

Build fails in upstream `sc` C sources with errors around old-style declarations/prototypes:

- `format.c`: `pow()` declaration/prototype mismatch (needs `<math.h>`, old local declaration)
- `interp.c`: K&R-style function pointers (`double (*fn)()`) incompatible with math function signatures

Representative errors:
- `error: too many arguments to function 'pow'`
- `error: passing argument 1 of 'fn1_eval' from incompatible pointer type`
- `error: too many arguments to function 'fn'`

### Relevant log output
```console
this derivation will be built:
  /nix/store/098k0qs56282kilmhvz8makj13g0p85r-sc-2024-08-15.drv
building '/nix/store/098k0qs56282kilmhvz8makj13g0p85r-sc-2024-08-15.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/4q00aggrvjvm0bj1hay018kvxhsjh8mh-source
source root is source
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
Checking for make(1) ... yes
Checking for make supports VPATH ... yes
Checking for -ffloat-store ... yes
Checking for strlcpy(3) ... yes
Checking for strlcat(3) ... yes
Checking for -lncursesw ... yes (#include <ncursesw/curses.h>, -I/usr/include/ncurses6, -L/usr/lib64/ncurses6)
Checking for wins_wch(3) ... yes
Checking for keyname(3) ... yes
Checking for isfinite(3) ... yes
Checking for sc(1) attr_get(3) ... yes
Checking for <stdbool.h> ... yes
Running phase: buildPhase
build flags: SHELL=/nix/store/f15k3dpilmiyv6zgpib289rnjykgr1r4-bash-5.3p9/bin/bash
gcc -I. -I.  -I/usr/include/ncurses6 -DHAVE_STRLCPY -DHAVE_STRLCAT  -DHAVE_ATTR_T -DHAVE_ATTR_GET -DHAVE_FIXTERM -DHAVE_RESETTERM -DHAVE_NCURSESW_CURSES_H -DHAVE_CURSES_WCH -DHAVE_CURSES_KEYNAME -DHAVE_ISFINITE -DHAVE_STDBOOL_H -DFBUFLEN=10240    -DDFLT_PAGER=\"less\" -c abbrev.c
gcc -I. -I.  -I/usr/include/ncurses6 -DHAVE_STRLCPY -DHAVE_STRLCAT  -DHAVE_ATTR_T -DHAVE_ATTR_GET -DHAVE_FIXTERM -DHAVE_RESETTERM -DHAVE_NCURSESW_CURSES_H -DHAVE_CURSES_WCH -DHAVE_CURSES_KEYNAME -DHAVE_ISFINITE -DHAVE_STDBOOL_H -DFBUFLEN=10240     -c cmds.c
cmds.c: In function 'openfile':
cmds.c:2553:16: warning: ignoring return value of 'dup' declared with attribute 'warn_unused_result' [-Wunused-result]
 2553 |         (void) dup(pipefd[0]);          /* connect to first pipe */
      |                ^~~~~~~~~~~~~~
cmds.c:2557:20: warning: ignoring return value of 'dup' declared with attribute 'warn_unused_result' [-Wunused-result]
 2557 |             (void) dup(pipefd[3]);      /* connect to second pipe */
      |                    ^~~~~~~~~~~~~~
cmds.c: In function 'readfile':
cmds.c:3077:9: warning: ignoring return value of 'freopen' declared with attribute 'warn_unused_result' [-Wunused-result]
 3077 |         freopen("/dev/tty", "r", stdin);
      |         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
cmds.c: In function 'backup_file':
cmds.c:3590:9: warning: ignoring return value of 'chown' declared with attribute 'warn_unused_result' [-Wunused-result]
 3590 |         chown(tpath, statbuf.st_uid, statbuf.st_gid);
      |         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
cmds.c: In function 'readfile':
cmds.c:2999:56: warning: '"' directive output may be truncated writing 1 byte into a region of size between 0 and 8189 [-Wformat-truncation=]
 2999 |             snprintf(save + l, sizeof(save) - l, " \"%s\"", fname);
      |                                                        ^~
In file included from /nix/store/rwalsamz4246k8f1zzxa54qx7w3fbzdg-glibc-2.42-47-dev/include/stdio.h:970,
                 from /nix/store/n7iyqawbhv90ikx7casy5sapwpqj870b-ncurses-6.6-dev/include/curses.h:247,
                 from compat.h:6,
                 from cmds.c:28:
In function 'snprintf',
    inlined from 'readfile' at cmds.c:2999:6:
/nix/store/rwalsamz4246k8f1zzxa54qx7w3fbzdg-glibc-2.42-47-dev/include/bits/stdio2.h:68:10: note: '__builtin___snprintf_chk' output between 4 and 8193 bytes into a destination of size 8191
   68 |   return __builtin___snprintf_chk (__s, __n, __USE_FORTIFY_LEVEL - 1,
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   69 |                                    __glibc_objsize (__s), __fmt,
      |                                    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   70 |                                    __va_arg_pack ());
      |                                    ~~~~~~~~~~~~~~~~~
gcc -I. -I.  -I/usr/include/ncurses6 -DHAVE_STRLCPY -DHAVE_STRLCAT  -DHAVE_ATTR_T -DHAVE_ATTR_GET -DHAVE_FIXTERM -DHAVE_RESETTERM -DHAVE_NCURSESW_CURSES_H -DHAVE_CURSES_WCH -DHAVE_CURSES_KEYNAME -DHAVE_ISFINITE -DHAVE_STDBOOL_H -DFBUFLEN=10240    -c color.c
gcc -I. -I.  -I/usr/include/ncurses6 -DHAVE_STRLCPY -DHAVE_STRLCAT  -DHAVE_ATTR_T -DHAVE_ATTR_GET -DHAVE_FIXTERM -DHAVE_RESETTERM -DHAVE_NCURSESW_CURSES_H -DHAVE_CURSES_WCH -DHAVE_CURSES_KEYNAME -DHAVE_ISFINITE -DHAVE_STDBOOL_H -DFBUFLEN=10240     -c crypt.c
gcc -I. -I.  -I/usr/include/ncurses6 -DHAVE_STRLCPY -DHAVE_STRLCAT  -DHAVE_ATTR_T -DHAVE_ATTR_GET -DHAVE_FIXTERM -DHAVE_RESETTERM -DHAVE_NCURSESW_CURSES_H -DHAVE_CURSES_WCH -DHAVE_CURSES_KEYNAME -DHAVE_ISFINITE -DHAVE_STDBOOL_H -DFBUFLEN=10240    -c format.c
format.c: In function 'engformat':
format.c:507:21: warning: conflicting types for built-in function 'pow'; expected 'double(double,  double)' [-Wbuiltin-declaration-mismatch]
  507 |     double engmant, pow(), engabs, engexp;
      |                     ^~~
format.c:99:1: note: 'pow' is declared in header '<math.h>'
   98 | #include "sc.h"
  +++ |+#include <math.h>
   99 | 
format.c:540:31: error: too many arguments to function 'pow'; expected 0, have 2
  540 |                 engmant = val/pow(10.0e0,engexp);
      |                               ^~~ ~~~~~~
format.c:507:21: note: declared here
  507 |     double engmant, pow(), engabs, engexp;
      |                     ^~~
make: *** [Makefile:503: format.o] Error 1
error: Cannot build '/nix/store/098k0qs56282kilmhvz8makj13g0p85r-sc-2024-08-15.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/6zqn62mj9jaiam39h79i5yfqcp6wmcdk-sc-2024-08-15
         /nix/store/shjqc8nw2w5f4929hnfgswgdfy89h6xb-sc-2024-08-15-man
       Last 25 log lines:
       > /nix/store/rwalsamz4246k8f1zzxa54qx7w3fbzdg-glibc-2.42-47-dev/include/bits/stdio2.h:68:10: note: '__builtin___snprintf_chk' output between 4 and 8193 bytes into a destination of size 8191
       >    68 |   return __builtin___snprintf_chk (__s, __n, __USE_FORTIFY_LEVEL - 1,
       >       |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
       >    69 |                                    __glibc_objsize (__s), __fmt,
       >       |                                    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
       >    70 |                                    __va_arg_pack ());
       >       |                                    ~~~~~~~~~~~~~~~~~
       > gcc -I. -I.  -I/usr/include/ncurses6 -DHAVE_STRLCPY -DHAVE_STRLCAT  -DHAVE_ATTR_T -DHAVE_ATTR_GET -DHAVE_FIXTERM -DHAVE_RESETTERM -DHAVE_NCURSESW_CURSES_H -DHAVE_CURSES_WCH -DHAVE_CURSES_KEYNAME -DHAVE_ISFINITE -DHAVE_STDBOOL_H -DFBUFLEN=10240    -c color.c
       > gcc -I. -I.  -I/usr/include/ncurses6 -DHAVE_STRLCPY -DHAVE_STRLCAT  -DHAVE_ATTR_T -DHAVE_ATTR_GET -DHAVE_FIXTERM -DHAVE_RESETTERM -DHAVE_NCURSESW_CURSES_H -DHAVE_CURSES_WCH -DHAVE_CURSES_KEYNAME -DHAVE_ISFINITE -DHAVE_STDBOOL_H -DFBUFLEN=10240     -c crypt.c
       > gcc -I. -I.  -I/usr/include/ncurses6 -DHAVE_STRLCPY -DHAVE_STRLCAT  -DHAVE_ATTR_T -DHAVE_ATTR_GET -DHAVE_FIXTERM -DHAVE_RESETTERM -DHAVE_NCURSESW_CURSES_H -DHAVE_CURSES_WCH -DHAVE_CURSES_KEYNAME -DHAVE_ISFINITE -DHAVE_STDBOOL_H -DFBUFLEN=10240    -c format.c
       > format.c: In function 'engformat':
       > format.c:507:21: warning: conflicting types for built-in function 'pow'; expected 'double(double,  double)' [-Wbuiltin-declaration-mismatch]
       >   507 |     double engmant, pow(), engabs, engexp;
       >       |                     ^~~
       > format.c:99:1: note: 'pow' is declared in header '<math.h>'
       >    98 | #include "sc.h"
       >   +++ |+#include <math.h>
       >    99 |
       > format.c:540:31: error: too many arguments to function 'pow'; expected 0, have 2
       >   540 |                 engmant = val/pow(10.0e0,engexp);
       >       |                               ^~~ ~~~~~~
       > format.c:507:21: note: declared here
       >   507 |     double engmant, pow(), engabs, engexp;
       >       |                     ^~~
       > make: *** [Makefile:503: format.o] Error 1
       For full logs, run:
         nix log /nix/store/098k0qs56282kilmhvz8makj13g0p85r-sc-2024-08-15.drv
```
### Additional context

I used an overlay to patch `sc`:
- add `<math.h>` in `format.c`
- remove old `pow()` local declaration in `format.c`
- force compile with `-std=gnu17`

This made `sc` build succeed locally.

### System metadata

this path will be fetched (1.7 KiB download, 4.2 KiB unpacked):
  /nix/store/diaj27rd2nzms2jmznb6g2961h6mlhjn-nix-info
copying path '/nix/store/diaj27rd2nzms2jmznb6g2961h6mlhjn-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.0-14-generic, Ubuntu, 24.04.3 LTS (Noble Numbat), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.33.1`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/wcfq7vbca0qmxphmibwnivj917h8i0mh-nixpkgs/nixpkgs`

### Notify maintainers

Patch `pkgs.sc` in nixpkgs (or pick upstream fix once merged), so users on unstable are not blocked.

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

_No response_

---
GitHub: https://github.com/NixOS/nixpkgs/issues/492855
