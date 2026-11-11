From: "aij" <aij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: kismet
Date: Wed, 11 Nov 2026 22:59:32 +0000
Message-ID: <586954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/586954
X-GitHub-Login: aij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

With `nixos-unstable-small` as of commit `c24da8b1d51f447e8faedcb5cb823b3f84346a60`
```
$ nix build .#kismet
```

Builds fine on x86_64 but fails on ARM64 (aarch64)



### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/352610052

### Relevant log output

```console
gcc -std=gnu11 -pthread -MMD -MP -Ikcompat/include -Ikcompat/upstream -Ikcompat/upstream/uapi -I/nix/store/82nrjwqj79ig8bhffnnwbiwjsrvfllzw-libusb-1.0.30-dev/include/libusb-1.0 -O2 -g -fPIE -Wall -Wextra  -Wno-unused-parameter -Wno-sign-compare -Wno-missing-field-initializers -Wno-address-of-packed-member -Wno-format-truncation -I. -Imac80211 -Idrivers -DFIRMWAREDIR=\"/nix/store/w7cxhkbszp86nnpf6ciwnj8n6si8swm3-kismet-2026-10-R1/share/kismet/firmware\" -c tools/uwifi_test.c -o tools/uwifi_test.o
In file included from /nix/store/g7kbla20y6grmjywc7v4d19x50hayn1m-glibc-2.44-57-dev/include/bits/sigcontext.h:30,
                 from /nix/store/g7kbla20y6grmjywc7v4d19x50hayn1m-glibc-2.44-57-dev/include/signal.h:301,
                 from tools/uwifi_test.c:23:
/nix/store/g7kbla20y6grmjywc7v4d19x50hayn1m-glibc-2.44-57-dev/include/asm/sigcontext.h:81:9: error: unknown type name '__u128'; did you mean '__u32'?
   81 |         __u128 vregs[32];
      |         ^~~~~~
      |         __u32
```

### Additional context

_No response_

### System metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 6.18.60, NixOS, 26.11 (Zokor), 26.11.20261030.e157219`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - nixpkgs: `/nix/store/vsn7kr5k75qd0lr275sd10fdfzimxnkk-source`


### Notify maintainers

@numinit 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/586954
