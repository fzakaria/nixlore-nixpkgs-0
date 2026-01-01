From: "l1npengfih" <l1npengfih@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: normalize
Date: Thu, 01 Jan 2026 11:57:42 +0000
Message-ID: <475866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/475866
X-GitHub-Login: l1npengfih
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

1. Use latest nixpkgs unstable
2. Include any package that uses normalize, or normalize itself into your configuration

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/317380679

### Relevant log output
```console
Output paths:
         /nix/store/98iinmxvk1g0ayhqpsxixscymzn5rah6-normalize-0.7.7
       Last 25 log lines:
       > make[3]: Leaving directory '/build/normalize-0.7.7/doc'
       > make[2]: Leaving directory '/build/normalize-0.7.7/doc'
       > Making all in nid3lib
       > make[2]: Entering directory '/build/normalize-0.7.7/nid3lib'
       > gcc -DHAVE_CONFIG_H -I. -I. -I..     -g -O2 -c comment.c
       > gcc -DHAVE_CONFIG_H -I. -I. -I..     -g -O2 -c frame_desc.c
       > frame_desc.c:30:5: warning: conflicting types for built-in function 'strcmp'; expected 'int(const char *, const char *)' [-Wbuiltin-declaration-mismatch]
       >    30 | int strcmp();
       >       |     ^~~~~~
       > frame_desc.c:27:1: note: 'strcmp' is declared in header '<string.h>'
       >    26 | #include <stdio.h>
       >   +++ |+#include <string.h>
       >    27 | #if STDC_HEADERS
       > frame_desc.c: In function 'id3_id_description':
       > frame_desc.c:213:9: error: too many arguments to function 'strcmp'; expected 0, have 2
       >   213 |     if (strcmp(id, d->id) == 0)
       >       |         ^~~~~~ ~~
       > frame_desc.c:30:5: note: declared here
       >    30 | int strcmp();
       >       |     ^~~~~~
       > make[2]: *** [Makefile:290: frame_desc.o] Error 1
       > make[2]: Leaving directory '/build/normalize-0.7.7/nid3lib'
       > make[1]: *** [Makefile:301: all-recursive] Error 1
       > make[1]: Leaving directory '/build/normalize-0.7.7'
       > make: *** [Makefile:230: all] Error 2
       For full logs, run:
         nix log /nix/store/852n52n2r482wb5vlzhsx8q4dynldg6v-normalize-0.7.7.drv
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.1, NixOS, 26.05 (Yarara), 26.05.20251218.c6245e8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+1`
 - nixpkgs: `/nix/store/24b29jfv23y9mh5ib7a5yljcgm0n65kw-source`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/475866
