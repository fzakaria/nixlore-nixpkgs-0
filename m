From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: wasilibc on staging on darwin
Date: Mon, 27 Oct 2025 08:00:11 +0000
Message-ID: <456112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/456112
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

git checkout staging
nix build .#thunderbird-esr

commit 0c3cea3a5b483ef3a0d25006b124cffd4a773343

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
| grep -v '^#define assert' \
    | grep -v '^#define __NO_INLINE__' \
    | grep -v '^#define __U\?INT.*_C(' \
    > "/nix/store/ks4my5c7clagk2grqzzxqij9cxhd8kc8-wasilibc-static-wasm32-unknown-wasi-27-share/share/predefined-macros.txt"
Warning: supplying the --target wasm32-wasi != wasm32-unknown-wasi argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compiler>
clang: warning: argument unused during compilation: '-rtlib=compiler-rt' [-Wunused-command-line-argument]
# Check that the computed metadata matches the expected metadata.
# This ignores whitespace because on Windows the output has CRLF line endings.
diff -wur "expected/wasm32-wasip1" "/nix/store/ks4my5c7clagk2grqzzxqij9cxhd8kc8-wasilibc-static-wasm32-unknown-wasi-27-share/share"
diff -wur expected/wasm32-wasip1/predefined-macros.txt /nix/store/ks4my5c7clagk2grqzzxqij9cxhd8kc8-wasilibc-static-wasm32-unknown-wasi-27-share/share/predefined-macros.txt
--- expected/wasm32-wasip1/predefined-macros.txt        1970-01-01 00:00:01.000000000 +0000
+++ /nix/store/ks4my5c7clagk2grqzzxqij9cxhd8kc8-wasilibc-static-wasm32-unknown-wasi-27-share/share/predefined-macros.txt        2025-10-27 07:57:20.476210558 +0000
@@ -2159,6 +2159,7 @@
 #define _IONBF 2
 #define _ISO646_H
 #define _LANGINFO_H
+#define _LIBCPP_HARDENING_MODE _LIBCPP_HARDENING_MODE_EXTENSIVE
 #define _LIBGEN_H
 #define _LIMITS_H
 #define _LOCALE_H
make: *** [Makefile:958: check-symbols] Error 1



error: Cannot build '/nix/store/ixwsa7xw09i31qdaxk5w63cbvn0y1x6r-wasm32-unknown-wasi-clang-wrapper-21.1.2.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/0wd3x6bhhvjcqwl9fv0z32r84f7i2sih-wasm32-unknown-wasi-clang-wrapper-21.1.2
error: Cannot build '/nix/store/qf5jyz48smcqvz7kwr578cpch1whplin-wasm32-unknown-wasi-clang-wrapper-21.1.2.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/dq403nvkdawb24pmylsds2dv08q4accy-wasm32-unknown-wasi-clang-wrapper-21.1.2
error: Cannot build '/nix/store/malbchim21h25gbls89nvvnskdylw0n3-thunderbird-unwrapped-140.4.0esr.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/3ay4l9261r7m51nq61prsr9rbg0zxmfh-thunderbird-unwrapped-140.4.0esr
         /nix/store/f65qb6x9gxydm4z43byn0nrs13irkla2-thunderbird-unwrapped-140.4.0esr-symbols
error: Cannot build '/nix/store/y5mdir44nw5aq36k32bxhl963gvp47f3-thunderbird-140.4.0esr.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/g0ka44kpgv56d606pva7plf7gj6fksag-thunderbird-140.4.0esr
```

### Additional context

_No response_

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.6.0, macOS 15.7.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/qcan6bnx37yk75sy4y0i989c5fgqmjjl-source`

### Notify maintainers

@matthewbauer @rvolosatovs @wucke13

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
GitHub: https://github.com/NixOS/nixpkgs/issues/456112
