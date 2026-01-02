From: "stefanboca" <stefanboca@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: cnijfilter2
Date: Fri, 02 Jan 2026 18:54:13 +0000
Message-ID: <476330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476330
X-GitHub-Login: stefanboca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

- `env NIXPKGS_ALLOW_UNFREE=1 nix build --impure github:NixOS/nixpkgs#cnijfilter2`

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
Making all in src
make[2]: Entering directory '/build/source/lgmon3/src'
gcc -DHAVE_CONFIG_H -I. -I..     -O2 -Wall -I/nix/store/ssxz4zrby6lxrcd15043jqdm0waiz8pk-libusb-1.0.29-dev/include/libusb-1.0 -I./common -I/nix/store/5nl2zr46dic7mxcw6cvbq85wa8c2gngh-libxml2-2.15.1-dev/include/libxml2 -MT cnijcomif.o -MD -MP -MF .deps/cnijcomif.Tpo -c -o cnijcomif.o cnijcomif.c
In file included from cnijcomif.c:38:
cnijlgmon3.h:26: warning: header guard '_CNIJLGMONN3_H_' followed by '#define' of a different macro [-Wheader-guard]
   26 | #ifndef _CNIJLGMONN3_H_
cnijlgmon3.h:27: note: '_CNIJLGMONN3_H' is defined here; did you mean '_CNIJLGMONN3_H_'?
   27 | #define _CNIJLGMONN3_H
cnijcomif.c: In function 'CNIF_GetSerialNum':
cnijcomif.c:202:9: warning: '__builtin_strncpy' specified bound 256 equals destination size [-Wstringop-truncation]
  202 |         strncpy(dev_uri, (const char *)buffer, CN_DEVICE_URI_LEN);
      |         ^
mv -f .deps/cnijcomif.Tpo .deps/cnijcomif.Po
gcc -DHAVE_CONFIG_H -I. -I..     -O2 -Wall -I/nix/store/ssxz4zrby6lxrcd15043jqdm0waiz8pk-libusb-1.0.29-dev/include/libusb-1.0 -I./common -I/nix/store/5nl2zr46dic7mxcw6cvbq85wa8c2gngh-libxml2-2.15.1-dev/include/libxml2 -MT cnijifusb.o -MD -MP -MF .deps/cnijifusb.Tpo -c -o cnijifusb.o cnijifusb.c
In file included from cnijifusb.c:44:
cnijlgmon3.h:26: warning: header guard '_CNIJLGMONN3_H_' followed by '#define' of a different macro [-Wheader-guard]
   26 | #ifndef _CNIJLGMONN3_H_
cnijlgmon3.h:27: note: '_CNIJLGMONN3_H' is defined here; did you mean '_CNIJLGMONN3_H_'?
   27 | #define _CNIJLGMONN3_H
cnijifusb.c: In function 'CNIF_USB_IsIvec':
cnijifusb.c:644:9: warning: '__builtin_strncpy' specified bound 4096 equals destination size [-Wstringop-truncation]
  644 |         strncpy(buffer, info, CN_READ_SIZE);
      |         ^
cnijifusb.c: In function 'CNIF_USB_IsPrinter':
cnijifusb.c:686:9: warning: '__builtin_strncpy' specified bound 4096 equals destination size [-Wstringop-truncation]
  686 |         strncpy(buffer, info, sizeof(buffer));
      |         ^
mv -f .deps/cnijifusb.Tpo .deps/cnijifusb.Po
gcc -DHAVE_CONFIG_H -I. -I..     -O2 -Wall -I/nix/store/ssxz4zrby6lxrcd15043jqdm0waiz8pk-libusb-1.0.29-dev/include/libusb-1.0 -I./common -I/nix/store/5nl2zr46dic7mxcw6cvbq85wa8c2gngh-libxml2-2.15.1-dev/include/libxml2 -MT cnijlgmon3.o -MD -MP -MF .deps/cnijlgmon3.Tpo -c -o cnijlgmon3.o cnijlgmon3.c
In file included from cnijlgmon3.c:35:
cnijlgmon3.h:26: warning: header guard '_CNIJLGMONN3_H_' followed by '#define' of a different macro [-Wheader-guard]
   26 | #ifndef _CNIJLGMONN3_H_
cnijlgmon3.h:27: note: '_CNIJLGMONN3_H' is defined here; did you mean '_CNIJLGMONN3_H_'?
   27 | #define _CNIJLGMONN3_H
cnijlgmon3.c: In function 'CNIF_GetResponse':
cnijlgmon3.c:987:31: warning: comparison between pointer and zero character constant [-Wpointer-compare]
  987 |                 if( supportID != '\0' ) {
      |                               ^~
cnijlgmon3.c:987:21: note: did you mean to dereference the pointer?
  987 |                 if( supportID != '\0' ) {
      |                     ^
cnijlgmon3.c:1059:63: warning: comparison between pointer and zero character constant [-Wpointer-compare]
 1059 |                                                 if( supportID != '\0' ){
      |                                                               ^~
cnijlgmon3.c:1059:53: note: did you mean to dereference the pointer?
 1059 |                                                 if( supportID != '\0' ){
      |                                                     ^
cnijlgmon3.c:954:17: warning: '__builtin_strncpy' output truncated before terminating nul copying 28 bytes from a string of the same length [-Wstringop-truncation]
  954 |                 strncpy( typePtnMaintenance, SVC_MAINTENANCE, strlen(SVC_MAINTENANCE) );
      |                 ^
In file included from /nix/store/dj43clc5ff7jjnfmhbaj6q4q0h8kpfpm-glibc-2.40-66-dev/include/string.h:548,
                 from cnijlgmon3.h:32:
In function 'strncat',
    inlined from 'CNIF_GetResponse' at cnijlgmon3.c:929:20:
/nix/store/dj43clc5ff7jjnfmhbaj6q4q0h8kpfpm-glibc-2.40-66-dev/include/bits/string_fortified.h:149:10: warning: '__builtin___strncat_chk' specified bound 16384 equals destination size [-Wstringop-overflow=]
  149 |   return __builtin___strncat_chk (__dest, __src, __len,
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
  150 |                                   __glibc_objsize (__dest));
      |                                   ~~~~~~~~~~~~~~~~~~~~~~~~~
cnijlgmon3.c: In function 'main':
cnijlgmon3.c:294:9: warning: '__builtin_strncpy' specified bound 256 equals destination size [-Wstringop-truncation]
  294 |         strncpy(dev_uri, argv[1], CN_DEVICE_URI_LEN);
      |         ^
mv -f .deps/cnijlgmon3.Tpo .deps/cnijlgmon3.Po
gcc -DHAVE_CONFIG_H -I. -I..     -O2 -Wall -I/nix/store/ssxz4zrby6lxrcd15043jqdm0waiz8pk-libusb-1.0.29-dev/include/libusb-1.0 -I./common -I/nix/store/5nl2zr46dic7mxcw6cvbq85wa8c2gngh-libxml2-2.15.1-dev/include/libxml2 -MT cnijifnet.o -MD -MP -MF .deps/cnijifnet.Tpo -c -o cnijifnet.o cnijifnet.c
In file included from cnijifnet.c:47:
cnijlgmon3.h:26: warning: header guard '_CNIJLGMONN3_H_' followed by '#define' of a different macro [-Wheader-guard]
   26 | #ifndef _CNIJLGMONN3_H_
cnijlgmon3.h:27: note: '_CNIJLGMONN3_H' is defined here; did you mean '_CNIJLGMONN3_H_'?
   27 | #define _CNIJLGMONN3_H
mv -f .deps/cnijifnet.Tpo .deps/cnijifnet.Po
gcc -DHAVE_CONFIG_H -I. -I..     -O2 -Wall -I/nix/store/ssxz4zrby6lxrcd15043jqdm0waiz8pk-libusb-1.0.29-dev/include/libusb-1.0 -I./common -I/nix/store/5nl2zr46dic7mxcw6cvbq85wa8c2gngh-libxml2-2.15.1-dev/include/libxml2 -MT keytext.o -MD -MP -MF .deps/keytext.Tpo -c -o keytext.o keytext.c
keytext.c: In function 'CheckFileExists.constprop':
keytext.c:61:9: warning: '__builtin___strncpy_chk' specified bound depends on the length of the source argument [-Wstringop-truncation]
   61 |         strncpy(full_filename, dirname, full_filename_len); /* Ver.3.60 */
      |         ^
keytext.c:57:29: note: length computed here
   57 |         full_filename_len = strlen (dirname) + 1 + strlen (filename) + 1;
      |                             ^~~~~~~~~~~~~~~~
mv -f .deps/keytext.Tpo .deps/keytext.Po
gcc -DHAVE_CONFIG_H -I. -I..     -O2 -Wall -I/nix/store/ssxz4zrby6lxrcd15043jqdm0waiz8pk-libusb-1.0.29-dev/include/libusb-1.0 -I./common -I/nix/store/5nl2zr46dic7mxcw6cvbq85wa8c2gngh-libxml2-2.15.1-dev/include/libxml2 -MT cnijifnet2.o -MD -MP -MF .deps/cnijifnet2.Tpo -c -o cnijifnet2.o cnijifnet2.c
In file included from cnijifnet2.c:47:
cnijlgmon3.h:26: warning: header guard '_CNIJLGMONN3_H_' followed by '#define' of a different macro [-Wheader-guard]
   26 | #ifndef _CNIJLGMONN3_H_
cnijlgmon3.h:27: note: '_CNIJLGMONN3_H' is defined here; did you mean '_CNIJLGMONN3_H_'?
   27 | #define _CNIJLGMONN3_H
In file included from ./common/libcnnet2.h:29,
                 from cnijifnet2.c:55:
./common/libcnnet2_type.h:51:14: error: 'bool' cannot be defined via 'typedef'
   51 | typedef char bool;
      |              ^~~~
./common/libcnnet2_type.h:51:14: note: 'bool' is a keyword with '-std=c23' onwards
./common/libcnnet2_type.h:51:1: warning: useless type name in empty declaration
   51 | typedef char bool;
      | ^~~~~~~
make[2]: *** [Makefile:426: cnijifnet2.o] Error 1
make[2]: Leaving directory '/build/source/lgmon3/src'
make[1]: *** [Makefile:422: all-recursive] Error 1
make[1]: Leaving directory '/build/source/lgmon3'
make: *** [Makefile:354: all] Error 2
```

### Additional context

Probably related to #475479

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.2, NixOS, 26.05 (Yarara), 26.05.20251228.c0b0e0f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.32.4`
 - nixpkgs: `/nix/store/7920r5i390pksrygvcda6pq8ygzk40d3-source`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/476330
