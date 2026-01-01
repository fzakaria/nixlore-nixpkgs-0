From: "wadeduvall" <wadeduvall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: ltrace
Date: Thu, 01 Jan 2026 12:18:06 +0000
Message-ID: <475879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/475879
X-GitHub-Login: wadeduvall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

`nix build --no-link -f. -L ltrace`

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

Failing

https://hydra.nixos.org/build/317873002

### Relevant log output

```console
Running /build/ltrace-0.7.91/testsuite/ltrace.minor/trace-clone.exp ...
compile failed for ltrace test, ./ltrace.minor/trace-clone.c: In function 'main':
./ltrace.minor/trace-clone.c:33:15: error: passing argument 1 of 'clone' from incompatible pointer type [-Wincompatible-pointer-types]
   33 |   pid = clone((myfunc)&child, stack + STACK_SIZE, CLONE_FS, NULL);
      |               ^~~~~~~~~~~~~~
      |               |
      |               int (*)(void)
In file included from /nix/store/dj43clc5ff7jjnfmhbaj6q4q0h8kpfpm-glibc-2.40-66-dev/include/sched.h:43,
                 from ./ltrace.minor/trace-clone.c:12:
/nix/store/dj43clc5ff7jjnfmhbaj6q4q0h8kpfpm-glibc-2.40-66-dev/include/bits/sched.h:86:25: note: expected 'int (*)(void *)' but argument is of type 'int (*)(void)'
   86 | extern int clone (int (*__fn) (void *__arg), void *__child_stack,
      |                   ~~~~~~^~~~~~~~~~~~~~~~~~~
./ltrace.minor/trace-clone.c:15:5: note: 'child' declared here
   15 | int child ()
      |     ^~~~~
Testcase compile failed, so all tests in this file will automatically fail.
FAIL: test case execution failed
exec sh -c {export LD_LIBRARY_PATH=/build/ltrace-0.7.91/testsuite/ltrace.minor;  /build/ltrace-0.7.91/testsuite/../ltrace -f -o /build/ltrace-0.7.91/testsuite/ltrace>
    while executing
"exec sh -c {export LD_LIBRARY_PATH=/build/ltrace-0.7.91/testsuite/ltrace.minor;  /build/ltrace-0.7.91/testsuite/../ltrace -f -o /build/ltrace-0.7.91/t..."
    invoked from within
"catch $command output"FAIL: clone in /build/ltrace-0.7.91/testsuite/ltrace.minor/trace-clone.ltrace for 0 times, should be 1
Running /build/ltrace-0.7.91/testsuite/ltrace.minor/trace-exec.exp ...
Running /build/ltrace-0.7.91/testsuite/ltrace.minor/trace-fork.exp ...
Running /build/ltrace-0.7.91/testsuite/ltrace.minor/trace-irelative.exp ...
Running /build/ltrace-0.7.91/testsuite/ltrace.torture/arm-singlestep.exp ...
Running /build/ltrace-0.7.91/testsuite/ltrace.torture/ia64-sigill.exp ...
Running /build/ltrace-0.7.91/testsuite/ltrace.torture/ppc-lwarx.exp ...
Running /build/ltrace-0.7.91/testsuite/ltrace.torture/signals.exp ...
Running /build/ltrace-0.7.91/testsuite/ltrace.torture/vfork-thread.exp ...

                ===  Summary ===

# of expected passes            243
# of unexpected failures        2
# of unsupported tests          1
```

### Additional context

This is likely caused by #475479 

### System metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.63, NixOS, 26.05 (Yarara), 26.05.20251228.c0b0e0f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+1`
 - nixpkgs: `/nix/store/xzl5dhddgjxp2p18h5qpkhvlkp8128j1-source`
```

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
GitHub: https://github.com/NixOS/nixpkgs/issues/475879
