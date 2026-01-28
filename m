From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: _86Box{,-with-roms}
Date: Wed, 28 Jan 2026 22:22:38 +0000
Message-ID: <484883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/484883
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

1. Try to build `_86Box`: `nix build nixpkgs#_86Box`
2. Get error

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/319877416

### Relevant log output

```console
error: Cannot build '/nix/store/84c0bzqd2n3yyq440j59lj0zgshplkii-86Box-5.3.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/ihap1an8hs316636irb8vj4np8yih1l7-86Box-5.3
       Last 50 log lines:
       > /build/source/src/codegen/codegen.h:326:48: warning: writing 1 byte into a region of size 0 [-Wstringop-overflow=]
       >   326 |     codeblock[block_current].data[block_pos++] = val;
       >       |     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~
       > /build/source/src/codegen/codegen.h: In function 'ropPOP_FS_16':
       > /build/source/src/codegen/codegen.h:110:13: note: at offset -2147483648 into destination object 'data' of size 2048
       >   110 |     uint8_t data[2048];
       >       |             ^~~~
       > In function 'addbyte',
       >     inlined from 'NEG_HOST_REG_W' at /build/source/src/codegen/codegen_ops_x86-64.h:3402:5,
       >     inlined from 'ropF7_w' at /build/source/src/codegen/codegen_ops_logic.h:499:13:
       > /build/source/src/codegen/codegen.h:326:48: warning: writing 1 byte into a region of size 0 [-Wstringop-overflow=]
       >   326 |     codeblock[block_current].data[block_pos++] = val;
       >       |     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~
       > /build/source/src/codegen/codegen.h: In function 'ropF7_w':
       > /build/source/src/codegen/codegen.h:110:13: note: at offset -2147483648 into destination object 'data' of size 2048
       >   110 |     uint8_t data[2048];
       >       |             ^~~~
       > In function 'addbyte',
       >     inlined from 'NEG_HOST_REG_W' at /build/source/src/codegen/codegen_ops_x86-64.h:3403:5,
       >     inlined from 'ropF7_w' at /build/source/src/codegen/codegen_ops_logic.h:499:13:
       > /build/source/src/codegen/codegen.h:326:48: warning: writing 1 byte into a region of size 0 [-Wstringop-overflow=]
       >   326 |     codeblock[block_current].data[block_pos++] = val;
       >       |     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~
       > /build/source/src/codegen/codegen.h: In function 'ropF7_w':
       > /build/source/src/codegen/codegen.h:110:13: note: at offset -2147483647 into destination object 'data' of size 2048
       >   110 |     uint8_t data[2048];
       >       |             ^~~~
       > In function 'addbyte',
       >     inlined from 'NEG_HOST_REG_W' at /build/source/src/codegen/codegen_ops_x86-64.h:3403:5,
       >     inlined from 'ropF7_w' at /build/source/src/codegen/codegen_ops_logic.h:499:13:
       > /build/source/src/codegen/codegen.h:326:48: warning: writing 1 byte into a region of size 0 [-Wstringop-overflow=]
       >   326 |     codeblock[block_current].data[block_pos++] = val;
       >       |     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~
       > /build/source/src/codegen/codegen.h: In function 'ropF7_w':
       > /build/source/src/codegen/codegen.h:110:13: note: at offset -2147483648 into destination object 'data' of size 2048
       >   110 |     uint8_t data[2048];
       >       |             ^~~~
       > In function 'addbyte',
       >     inlined from 'NEG_HOST_REG_L' at /build/source/src/codegen/codegen_ops_x86-64.h:3411:5,
       >     inlined from 'ropF7_l' at /build/source/src/codegen/codegen_ops_logic.h:547:13:
       > /build/source/src/codegen/codegen.h:326:48: warning: writing 1 byte into a region of size 0 [-Wstringop-overflow=]
       >   326 |     codeblock[block_current].data[block_pos++] = val;
       >       |     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~
       > /build/source/src/codegen/codegen.h: In function 'ropF7_l':
       > /build/source/src/codegen/codegen.h:110:13: note: at offset -2147483648 into destination object 'data' of size 2048
       >   110 |     uint8_t data[2048];
       >       |             ^~~~
       > [ 89%] Built target dynarec
       > [ 89%] Built target cpu
       > make: *** [Makefile:156: all] Error 2
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.7-cachyos-lto, NixOS, 26.05 (Yarara), 26.05.20260126.bfc1b8a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - nixpkgs: `/nix/store/12azrzlywd7jmsg1q9n4dpqqgb33p2wl-source`

### Notify maintainers

@jchv @matteo-pacini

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
GitHub: https://github.com/NixOS/nixpkgs/issues/484883
