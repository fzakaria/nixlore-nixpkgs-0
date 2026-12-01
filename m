From: "quentinmit" <quentinmit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: below on aarch64
Date: Tue, 01 Dec 2026 02:44:23 +0000
Message-ID: <595912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/595912
X-GitHub-Login: quentinmit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Beta (26.11)

### Steps to reproduce
```
nix build nixpkgs#legacyPackages.aarch64-linux.below
```
### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/job/nixos/unstable/nixpkgs.below.aarch64-linux

### Relevant log output
```console
<snip>
  In file included from /nix/store/g7kbla20y6grmjywc7v4d19x50hayn1m-glibc-2.44-57-dev/include/bits/sigcontext.h:30,
                   from /nix/store/g7kbla20y6grmjywc7v4d19x50hayn1m-glibc-2.44-57-dev/include/signal.h:301,
                   from /nix/store/g7kbla20y6grmjywc7v4d19x50hayn1m-glibc-2.44-57-dev/include/sys/param.h:28,
                   from btf.c:13:
  /nix/store/g7kbla20y6grmjywc7v4d19x50hayn1m-glibc-2.44-57-dev/include/asm/sigcontext.h:81:9: error: unknown type name '__u128'; did you mean '__u32'?
     81 |         __u128 vregs[32];
        |         ^~~~~~
        |         __u32
<snip>
  In file included from /nix/store/g7kbla20y6grmjywc7v4d19x50hayn1m-glibc-2.44-57-dev/include/asm/bpf_perf_event.h:5,
                   from /nix/store/g7kbla20y6grmjywc7v4d19x50hayn1m-glibc-2.44-57-dev/include/linux/bpf_perf_event.h:11,
                   from libbpf.c:36:
  /nix/store/g7kbla20y6grmjywc7v4d19x50hayn1m-glibc-2.44-57-dev/include/asm/ptrace.h:96:9: error: unknown type name '__u128'; did you mean '__u32'?
     96 |         __u128          vregs[32];
        |         ^~~~~~
        |         __u32
<snip>
```
### Additional context

The same package builds correctly on `x86_64-linux`; there is something specific about `aarch64-linux` that causes this build failure. Until a month ago, this package built and ran correctly on aarch64. (Note that I linked to the `unstable` Hydra job above; the 26.11 release branch only has [a single, failed build](https://hydra.nixos.org/job/nixos/release-26.11/nixpkgs.below.aarch64-linux/all).)

### System metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 7.3.4, NixOS, 26.11 (Zokor), 26.11.20261129.113c616`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.36.0`
 - nixpkgs: `/nix/store/1g243q7nrbyzp9k2sr9wzjxl8916k1cj-source`

### Notify maintainers

@globin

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
GitHub: https://github.com/NixOS/nixpkgs/issues/595912
