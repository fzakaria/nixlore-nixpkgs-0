From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: ceph
Date: Thu, 01 Oct 2026 14:21:30 +0000
Message-ID: <569044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/569044
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

1. build `ceph`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/347299843/step/3/log

### Relevant log output
```console
In file included from /build/ceph-20.2.4.tar.gz-patched/src/cls/lock/cls_lock_types.cc:15:
/build/ceph-20.2.4.tar.gz-patched/src/common/Formatter.h:209:55: error: 'uint64_t' has not been declared
  209 |     virtual void dump_unsigned(std::string_view name, uint64_t u) = 0;
      |                                                       ^~~~~~~~
/build/ceph-20.2.4.tar.gz-patched/src/common/Formatter.h:17:1: note: 'uint64_t' is defined in header '<cstdint>'; this is probably fixable by adding '#include <cstdint>'
   16 | #include <map>
  +++ |+#include <cstdint>
   17 | #include <vector>
/build/ceph-20.2.4.tar.gz-patched/src/common/Formatter.h:310:47: error: 'uint64_t' has not been declared
  310 |     void dump_unsigned(std::string_view name, uint64_t u) override;
      |                                               ^~~~~~~~
/build/ceph-20.2.4.tar.gz-patched/src/common/Formatter.h:310:47: note: 'uint64_t' is defined in header '<cstdint>'; this is probably fixable by adding '#include <cstdint>'
/build/ceph-20.2.4.tar.gz-patched/src/common/Formatter.h:428:47: error: 'uint64_t' has not been declared
  428 |     void dump_unsigned(std::string_view name, uint64_t u) override;
      |                                               ^~~~~~~~
/build/ceph-20.2.4.tar.gz-patched/src/common/Formatter.h:428:47: note: 'uint64_t' is defined in header '<cstdint>'; this is probably fixable by adding '#include <cstdint>'
/build/ceph-20.2.4.tar.gz-patched/src/common/Formatter.h:485:47: error: 'uint64_t' has not been declared
  485 |     void dump_unsigned(std::string_view name, uint64_t u) override;
      |                                               ^~~~~~~~
/build/ceph-20.2.4.tar.gz-patched/src/common/Formatter.h:485:47: note: 'uint64_t' is defined in header '<cstdint>'; this is probably fixable by adding '#include <cstdint>'
/build/ceph-20.2.4.tar.gz-patched/src/common/Formatter.h:517:33: error: 'uint64_t' was not declared in this scope
  517 |   std::string fixed_u_to_string(uint64_t num, int scale);
      |                                 ^~~~~~~~
/build/ceph-20.2.4.tar.gz-patched/src/common/Formatter.h:517:33: note: 'uint64_t' is defined in header '<cstdint>'; this is probably fixable by adding '#include <cstdint>'
/build/ceph-20.2.4.tar.gz-patched/src/common/Formatter.h:517:47: error: expected primary-expression before 'int'
  517 |   std::string fixed_u_to_string(uint64_t num, int scale);
      |                                               ^~~
```
### Additional context

- extracted from https://github.com/NixOS/nixpkgs/issues/560235#issuecomment-5930539015
- upstream issue https://github.com/ceph/ceph/pull/71939

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.2.0, NixOS, 26.11 (Zokor), 26.11.20260825.08eff66`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `"home-manager, nixos-unstable"`
 - nixpkgs: `/nix/store/nvxhkk3gxcd12sqf1a073gnxknlf6g1b-source`

### Notify maintainers

@adevress @alexanderkjeldaas @johanot @krav @nh2 @benaryorg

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
GitHub: https://github.com/NixOS/nixpkgs/issues/569044
