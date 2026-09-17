From: "debtquity" <debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: stargate-libcds
Date: Thu, 17 Sep 2026 07:23:28 +0000
Message-ID: <564129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/564129
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

nix build github:nixos/nixpkgs/2cc2cc7be4ae2ae1a95d5df1da4feb0f0881a7f8#stargate-libcds

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/345211052/step/3/log

### Relevant log output

```console
build flags: SHELL=/nix/store/idnyqaaix26szkvhs1mjgi7990jajz9a-bash-5.3p15/bin/bash
# Compile the shared library
gcc \
    -Wall -fPIC -O2 -mfpmath=sse -mssse3 -shared \
    src/hashtable.c src/fast-sll.c src/list.c src/queue.c src/dl-list.c src/objectstore.c src/hashtable/entry.c src/hashtable/hash.c src/hashtable/bucket.c src/bytestr.c -Iinclude -o libcds.so
gcc: error: unrecognized command-line option '-mfpmath=sse'
gcc: error: unrecognized command-line option '-mssse3'
make: *** [Makefile:151: shared] Error 1
```

### Additional context

Issue only occurs on `aarch64` platforms. Current implementation will leave `PLAT_FLAGS` as undefined when this package is built on `aarch64` hosts, thus default to upstream Makefile definition of `PLAT_FLAGS` which will add `x86_64` relevant flags to gcc on all platforms [1].

[1] https://github.com/d3v-t00Lz/libcds/blob/1.0.0/Makefile#L10

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.6.0, macOS 26.7`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/p9br0y2kmil5j5k85jczva3kdqy6hmnj-source`

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/564129
