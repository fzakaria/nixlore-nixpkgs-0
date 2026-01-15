From: "lorenbrichter" <lorenbrichter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pkgsMusl.which
Date: Thu, 15 Jan 2026 11:41:08 +0000
Message-ID: <480345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/480345
X-GitHub-Login: lorenbrichter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

default.nix:
`{ pkgs ? (import <nixpkgs> {}).pkgsMusl } : pkgs.which`

getopt() redefined.

Hydra down unfortunately, but I imagine the build failure carries over.

Fixable with overrideAttrs NIX_CFLAGS_COMPILE adding `-D_GNU_SOURCE -std=gnu89 -Wno-error`
(but I'm not sure if that's the "cleanest" fix)

cc @mdaniels5757

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output
```console
make[2]: Entering directory '/build/which-2.23'
gcc -DHAVE_CONFIG_H -I.     -g -O2 -c -o getopt.o getopt.c
gcc -DHAVE_CONFIG_H -I.     -g -O2 -c -o getopt1.o getopt1.c
gcc -DHAVE_CONFIG_H -I.     -g -O2 -c -o bash.o bash.c
gcc -DHAVE_CONFIG_H -I.     -g -O2 -c -o which.o which.c
gcc -DHAVE_CONFIG_H -I.     -g -O2 -c -o tilde.o tilde.c
In file included from which.c:22:
getopt.h:105:12: error: conflicting types for ‘getopt’; have ‘int(void)’
  105 | extern int getopt();
      |            ^~~~~~
In file included from /nix/store/vrk5547xdddfwylz394jdzbyz45y3id7-fortify-headers-1.1alpine3/include/unistd.h:23,
                 from sys.h:21,
                 from which.c:19:
/nix/store/nw1i234qfqfg16xvpbn73k6q3f6638sg-musl-1.2.5-dev/include/unistd.h:127:5: note: previous declaration of ‘getopt’ with type ‘int(int,  char * const*, const char *)’
  127 | int getopt(int, char * const [], const char *);
      |     ^~~~~~
make[2]: *** [Makefile:599: which.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[2]: Leaving directory '/build/which-2.23'
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.2, NixOS, 26.05 (Yarara), 26.05pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+1`
 - nixpkgs: `/nix/store/lv4kcr2y4b9k4ynhkga157507zxf372b-source`

### Notify maintainers

@mdaniels5757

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
GitHub: https://github.com/NixOS/nixpkgs/issues/480345
