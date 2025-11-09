From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: swift on staging-next on darwin
Date: Sun, 09 Nov 2025 00:32:35 +0000
Message-ID: <459914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/459914
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

stagine-next

### Steps to reproduce
```
 git log|head
commit 00d4ea150fc9df90d7345c991779184009cdfcf5
Merge: eca10a6f5d49 bb2e2e26e932
Author: K900 <me@0upti.me>
Date:   Sat Nov 8 23:22:31 2025 +0300

    Merge remote-tracking branch 'origin/master' into staging-next

commit bb2e2e26e932fa79405c91542bfb28c43e113200
Merge: b6dff13a8531 0c5e72e93700
Author: nixpkgs-ci[bot] <190413589+nixpkgs-ci[bot]@users.noreply.github.com>
```
git checkout staging-next
nix build .#swift

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output
```console
❯ nix build .#swift
error: Cannot build '/nix/store/8aqgrc66kqgfhadji7fjrqlhnfzafgph-swift-5.10.1.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/c08k2l02znl7wzyi8j6rav8cngi7yjl8-swift-5.10.1-lib
         /nix/store/d6sli0clw44vk40p5qh3hdrnfb965b3c-swift-5.10.1-man
         /nix/store/gnhdpvd8r6fdmc6rn4x41zb2v4zs2jyh-swift-5.10.1
         /nix/store/nfhkjq64d0ba9yria1yqi1917r30f198-swift-5.10.1-dev
         /nix/store/rv1nz79fl1ys01ym98fjyv6f50r5sshv-swift-5.10.1-doc
       Last 25 log lines:
       >   ::os_unfair_lock_unlock(&handle);
       >   ^~~~~~~~~~~~~~~~~~~~~~~
       > /nix/store/rrjy7x4jpxp92gs1prpbg79ng0mcl5hj-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX14.4.sdk/usr/include/os/lock.h:155:6: note: 'os_unfair_lock_unlock' has been marked as being introduced in macOS 10.12 here, but the deployment target is macOS 10.9.0
       > void os_unfair_lock_unlock(os_unfair_lock_t lock);
       >      ^
       > /nix/var/nix/builds/nix-8915-4052967047/src/swift/include/swift/Threading/Impl/Darwin.h:130:3: note: enclose 'os_unfair_lock_unlock' in a __builtin_available check to silence this warning
       >   ::os_unfair_lock_unlock(&handle);
       >   ^~~~~~~~~~~~~~~~~~~~~~~
       > In file included from /nix/var/nix/builds/nix-8915-4052967047/src/swift/stdlib/toolchain/Compatibility56/Concurrency/TaskAlloc.cpp:20:
       > In file included from /nix/var/nix/builds/nix-8915-4052967047/src/swift/stdlib/toolchain/Compatibility56/include/Runtime/Concurrency.h:20:
       > In file included from /nix/var/nix/builds/nix-8915-4052967047/src/swift/stdlib/toolchain/Compatibility56/include/Concurrency/Task.h:27:
       > /nix/var/nix/builds/nix-8915-4052967047/src/swift/stdlib/toolchain/Compatibility56/include/Concurrency/VoucherShims.h:73:3: error: 'os_release' is only available on macOS 10.10 or newer [-Werror,-Wunguarded-availability]
       >   os_release(voucher);
       >   ^~~~~~~~~~
       > /nix/store/rrjy7x4jpxp92gs1prpbg79ng0mcl5hj-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX14.4.sdk/usr/include/os/object.h:321:1: note: 'os_release' has been marked as being introduced in macOS 10.10 here, but the deployment target is macOS 10.9.0
       > os_release(void *object);
       > ^
       > /nix/var/nix/builds/nix-8915-4052967047/src/swift/stdlib/toolchain/Compatibility56/include/Concurrency/VoucherShims.h:73:3: note: enclose 'os_release' in a __builtin_available check to silence this warning
       >   os_release(voucher);
       >   ^~~~~~~~~~
       > /nix/var/nix/builds/nix-8915-4052967047/src/swift/stdlib/toolchain/Compatibility56/Concurrency/TaskAlloc.cpp:44:26: warning: declaration requires an exit-time destructor [-Wexit-time-destructors]
       >   static GlobalAllocator global;
       >                          ^
       > 1 warning and 15 errors generated.
       > ninja: build stopped: subcommand failed.
       For full logs, run:
         nix log /nix/store/8aqgrc66kqgfhadji7fjrqlhnfzafgph-swift-5.10.1.drv
error: Cannot build '/nix/store/8aqgrc66kqgfhadji7fjrqlhnfzafgph-swift-5.10.1.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/c08k2l02znl7wzyi8j6rav8cngi7yjl8-swift-5.10.1-lib
         /nix/store/d6sli0clw44vk40p5qh3hdrnfb965b3c-swift-5.10.1-man
         /nix/store/gnhdpvd8r6fdmc6rn4x41zb2v4zs2jyh-swift-5.10.1
         /nix/store/nfhkjq64d0ba9yria1yqi1917r30f198-swift-5.10.1-dev
         /nix/store/rv1nz79fl1ys01ym98fjyv6f50r5sshv-swift-5.10.1-doc
       Last 25 log lines:
       >   ::os_unfair_lock_unlock(&handle);
       >   ^~~~~~~~~~~~~~~~~~~~~~~
       > /nix/store/rrjy7x4jpxp92gs1prpbg79ng0mcl5hj-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX14.4.sdk/usr/include/os/lock.h:155:6: note: 'os_unfair_lock_unlock' has been marked as being introduced in macOS 10.12 here, but the deployment target is macOS 10.9.0
       > void os_unfair_lock_unlock(os_unfair_lock_t lock);
       >      ^
       > /nix/var/nix/builds/nix-8915-4052967047/src/swift/include/swift/Threading/Impl/Darwin.h:130:3: note: enclose 'os_unfair_lock_unlock' in a __builtin_available check to silence this warning
       >   ::os_unfair_lock_unlock(&handle);
       >   ^~~~~~~~~~~~~~~~~~~~~~~
       > In file included from /nix/var/nix/builds/nix-8915-4052967047/src/swift/stdlib/toolchain/Compatibility56/Concurrency/TaskAlloc.cpp:20:
       > In file included from /nix/var/nix/builds/nix-8915-4052967047/src/swift/stdlib/toolchain/Compatibility56/include/Runtime/Concurrency.h:20:
       > In file included from /nix/var/nix/builds/nix-8915-4052967047/src/swift/stdlib/toolchain/Compatibility56/include/Concurrency/Task.h:27:
       > /nix/var/nix/builds/nix-8915-4052967047/src/swift/stdlib/toolchain/Compatibility56/include/Concurrency/VoucherShims.h:73:3: error: 'os_release' is only available on macOS 10.10 or newer [-Werror,-Wunguarded-availability]
       >   os_release(voucher);
       >   ^~~~~~~~~~
       > /nix/store/rrjy7x4jpxp92gs1prpbg79ng0mcl5hj-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX14.4.sdk/usr/include/os/object.h:321:1: note: 'os_release' has been marked as being introduced in macOS 10.10 here, but the deployment target is macOS 10.9.0
       > os_release(void *object);
       > ^
       > /nix/var/nix/builds/nix-8915-4052967047/src/swift/stdlib/toolchain/Compatibility56/include/Concurrency/VoucherShims.h:73:3: note: enclose 'os_release' in a __builtin_available check to silence this warning
       >   os_release(voucher);
       >   ^~~~~~~~~~
       > /nix/var/nix/builds/nix-8915-4052967047/src/swift/stdlib/toolchain/Compatibility56/Concurrency/TaskAlloc.cpp:44:26: warning: declaration requires an exit-time destructor [-Wexit-time-destructors]
       >   static GlobalAllocator global;
       >                          ^
       > 1 warning and 15 errors generated.
       > ninja: build stopped: subcommand failed.
       For full logs, run:
         nix log /nix/store/8aqgrc66kqgfhadji7fjrqlhnfzafgph-swift-5.10.1.drv
error: Cannot build '/nix/store/8aqgrc66kqgfhadji7fjrqlhnfzafgph-swift-5.10.1.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/c08k2l02znl7wzyi8j6rav8cngi7yjl8-swift-5.10.1-lib
         /nix/store/d6sli0clw44vk40p5qh3hdrnfb965b3c-swift-5.10.1-man
         /nix/store/gnhdpvd8r6fdmc6rn4x41zb2v4zs2jyh-swift-5.10.1
         /nix/store/nfhkjq64d0ba9yria1yqi1917r30f198-swift-5.10.1-dev
         /nix/store/rv1nz79fl1ys01ym98fjyv6f50r5sshv-swift-5.10.1-doc
       Last 25 log lines:
       >   ::os_unfair_lock_unlock(&handle);
       >   ^~~~~~~~~~~~~~~~~~~~~~~
       > /nix/store/rrjy7x4jpxp92gs1prpbg79ng0mcl5hj-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX14.4.sdk/usr/include/os/lock.h:155:6: note: 'os_unfair_lock_unlock' has been marked as being introduced in macOS 10.12 here, but the deployment target is macOS 10.9.0
       > void os_unfair_lock_unlock(os_unfair_lock_t lock);
       >      ^
       > /nix/var/nix/builds/nix-8915-4052967047/src/swift/include/swift/Threading/Impl/Darwin.h:130:3: note: enclose 'os_unfair_lock_unlock' in a __builtin_available check to silence this warning
       >   ::os_unfair_lock_unlock(&handle);
       >   ^~~~~~~~~~~~~~~~~~~~~~~
       > In file included from /nix/var/nix/builds/nix-8915-4052967047/src/swift/stdlib/toolchain/Compatibility56/Concurrency/TaskAlloc.cpp:20:
       > In file included from /nix/var/nix/builds/nix-8915-4052967047/src/swift/stdlib/toolchain/Compatibility56/include/Runtime/Concurrency.h:20:
       > In file included from /nix/var/nix/builds/nix-8915-4052967047/src/swift/stdlib/toolchain/Compatibility56/include/Concurrency/Task.h:27:
       > /nix/var/nix/builds/nix-8915-4052967047/src/swift/stdlib/toolchain/Compatibility56/include/Concurrency/VoucherShims.h:73:3: error: 'os_release' is only available on macOS 10.10 or newer [-Werror,-Wunguarded-availability]
       >   os_release(voucher);
       >   ^~~~~~~~~~
       > /nix/store/rrjy7x4jpxp92gs1prpbg79ng0mcl5hj-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX14.4.sdk/usr/include/os/object.h:321:1: note: 'os_release' has been marked as being introduced in macOS 10.10 here, but the deployment target is macOS 10.9.0
       > os_release(void *object);
       > ^
       > /nix/var/nix/builds/nix-8915-4052967047/src/swift/stdlib/toolchain/Compatibility56/include/Concurrency/VoucherShims.h:73:3: note: enclose 'os_release' in a __builtin_available check to silence this warning
       >   os_release(voucher);
       >   ^~~~~~~~~~
       > /nix/var/nix/builds/nix-8915-4052967047/src/swift/stdlib/toolchain/Compatibility56/Concurrency/TaskAlloc.cpp:44:26: warning: declaration requires an exit-time destructor [-Wexit-time-destructors]
       >   static GlobalAllocator global;
       >                          ^
       > 1 warning and 15 errors generated.
       > ninja: build stopped: subcommand failed.
       For full logs, run:
         nix log /nix/store/8aqgrc66kqgfhadji7fjrqlhnfzafgph-swift-5.10.1.drv
error: Cannot build '/nix/store/g6zn2yi3bkrnsn72f37svjaq5yrngws2-swift-wrapper-5.10.1.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/w8pp5dh9c23d2g2aa62m83zpk1wxnhi3-swift-wrapper-5.10.1-man
         /nix/store/x2yz8a0s3chfqxkywr1kgkr4bchsa60l-swift-wrapper-5.10.1
user in Mac in nixpkgs on  staging-next took 18m37s
```
### Additional context

_No response_

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.6.0, macOS 15.7.3`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/ndig4f4dx8bmrmyr5vfm19g02r9l9ggm-source`

### Notify maintainers

@dduan @Samasaur1 @stephank @trepetti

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
GitHub: https://github.com/NixOS/nixpkgs/issues/459914
