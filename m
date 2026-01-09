From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: which (musl)
Date: Fri, 09 Jan 2026 21:41:52 +0000
Message-ID: <478542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/478542
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

`nix-build -A pkgsMusl.which` on master

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/318378260/nixlog/1

### Relevant log output

```console
Running phase: buildPhase
build flags: -j32 SHELL=/nix/store/yrjsd3cq6611np8gm9n4w55i533r5b67-bash-5.3p3/bin/bash
make  all-recursive
make[1]: Entering directory '/build/which-2.23'
Making all in .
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
make[1]: *** [Makefile:819: all-recursive] Error 1
make[1]: Leaving directory '/build/which-2.23'
make: *** [Makefile:473: all] Error 2
```

### Additional context

`which` is needed for GHC, so all of haskell is currently broken for musl.

### System metadata

x86_64-linux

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
GitHub: https://github.com/NixOS/nixpkgs/issues/478542
