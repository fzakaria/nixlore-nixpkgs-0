From: "9p4" <9p4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: ccls
Date: Tue, 07 Oct 2025 18:07:19 +0000
Message-ID: <449588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/449588
X-GitHub-Login: 9p4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

`nix build git+https://github.com/NixOS/nixpkgs?ref=master&rev=8913c168d1c56dc49a7718685968f38752171c3b#ccls`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/308807933

### Relevant log output
```console
error: builder for '/nix/store/m6w5na8a3qd9q4ymcfhj9fg4jll5psvq-ccls-0.20241108.drv' failed with exit code 2;
       last 25 log lines:
       >                  from /build/source/src/project.cc:6:
       > In member function 'unsigned int llvm::SmallDenseMap<KeyT, ValueT, InlineBuckets, KeyInfoT, BucketT>::getNumBuckets() const [with KeyT = unsigned int; ValueT = int; unsigned int InlineBuckets = 4; KeyInfoT = llvm::DenseMapInfo<unsigned int>; BucketT = llvm::detail::DenseMapPair<unsigned int, int>]',
       >     inlined from 'unsigned int llvm::DenseMapBase<DerivedT, KeyT, ValueT, KeyInfoT, BucketT>::getNumBuckets() const [with DerivedT = llvm::SmallDenseMap<unsigned int, int>; KeyT = unsigned int; ValueT = int; KeyInfoT = llvm::DenseMapInfo<unsigned int>; BucketT = llvm::detail::DenseMapPair<unsigned int, int>]' at /nix/store/j6ri9hih7lqnyyp1i6has8xwcvkiy3zj-llvm-21.1.1-dev/include/llvm/ADT/DenseMap.h:578:62,
       >     inlined from 'BucketT* llvm::DenseMapBase<DerivedT, KeyT, ValueT, KeyInfoT, BucketT>::getBucketsEnd() [with DerivedT = llvm::SmallDenseMap<unsigned int, int>; KeyT = unsigned int; ValueT = int; KeyInfoT = llvm::DenseMapInfo<unsigned int>; BucketT = llvm::detail::DenseMapPair<unsigned int, int>]' at /nix/store/j6ri9hih7lqnyyp1i6has8xwcvkiy3zj-llvm-21.1.1-dev/include/llvm/ADT/DenseMap.h:581:65,
       >     inlined from 'void llvm::DenseMapBase<DerivedT, KeyT, ValueT, KeyInfoT, BucketT>::initEmpty() [with DerivedT = llvm::SmallDenseMap<unsigned int, int>; KeyT = unsigned int; ValueT = int; KeyInfoT = llvm::DenseMapInfo<unsigned int>; BucketT = llvm::detail::DenseMapPair<unsigned int, int>]' at /nix/store/j6ri9hih7lqnyyp1i6has8xwcvkiy3zj-llvm-21.1.1-dev/include/llvm/ADT/DenseMap.h:442:55,
       >     inlined from 'void llvm::DenseMapBase<DerivedT, KeyT, ValueT, KeyInfoT, BucketT>::moveFromOldBuckets(BucketT*, BucketT*) [with DerivedT = llvm::SmallDenseMap<unsigned int, int>; KeyT = unsigned int; ValueT = int; KeyInfoT = llvm::DenseMapInfo<unsigned int>; BucketT = llvm::detail::DenseMapPair<unsigned int, int>]' at /nix/store/j6ri9hih7lqnyyp1i6has8xwcvkiy3zj-llvm-21.1.1-dev/include/llvm/ADT/DenseMap.h:458:14,
       >     inlined from 'void llvm::SmallDenseMap<KeyT, ValueT, InlineBuckets, KeyInfoT, BucketT>::grow(unsigned int) [with KeyT = unsigned int; ValueT = int; unsigned int InlineBuckets = 4; KeyInfoT = llvm::DenseMapInfo<unsigned int>; BucketT = llvm::detail::DenseMapPair<unsigned int, int>]' at /nix/store/j6ri9hih7lqnyyp1i6has8xwcvkiy3zj-llvm-21.1.1-dev/include/llvm/ADT/DenseMap.h:1128:31,
       >     inlined from 'void llvm::DenseMapBase<DerivedT, KeyT, ValueT, KeyInfoT, BucketT>::grow(unsigned int) [with DerivedT = llvm::SmallDenseMap<unsigned int, int>; KeyT = unsigned int; ValueT = int; KeyInfoT = llvm::DenseMapInfo<unsigned int>; BucketT = llvm::detail::DenseMapPair<unsigned int, int>]' at /nix/store/j6ri9hih7lqnyyp1i6has8xwcvkiy3zj-llvm-21.1.1-dev/include/llvm/ADT/DenseMap.h:587:68,
       >     inlined from 'BucketT* llvm::DenseMapBase<DerivedT, KeyT, ValueT, KeyInfoT, BucketT>::InsertIntoBucketImpl(const LookupKeyT&, BucketT*) [with LookupKeyT = unsigned int; DerivedT = llvm::SmallDenseMap<unsigned int, int>; KeyT = unsigned int; ValueT = int; KeyInfoT = llvm::DenseMapInfo<unsigned int>; BucketT = llvm::detail::DenseMapPair<unsigned int, int>]' at /nix/store/j6ri9hih7lqnyyp1i6has8xwcvkiy3zj-llvm-21.1.1-dev/include/llvm/ADT/DenseMap.h:633:17,
       >     inlined from 'BucketT* llvm::DenseMapBase<DerivedT, KeyT, ValueT, KeyInfoT, BucketT>::InsertIntoBucket(BucketT*, KeyArg&&, ValueArgs&& ...) [with KeyArg = const unsigned int&; ValueArgs = {}; DerivedT = llvm::SmallDenseMap<unsigned int, int>; KeyT = unsigned int; ValueT = int; KeyInfoT = llvm::DenseMapInfo<unsigned int>; BucketT = llvm::detail::DenseMapPair<unsigned int, int>]' at /nix/store/j6ri9hih7lqnyyp1i6has8xwcvkiy3zj-llvm-21.1.1-dev/include/llvm/ADT/DenseMap.h:594:37,
       >     inlined from 'ValueT& llvm::DenseMapBase<DerivedT, KeyT, ValueT, KeyInfoT, BucketT>::operator[](const KeyT&) [with DerivedT = llvm::SmallDenseMap<unsigned int, int>; KeyT = unsigned int; ValueT = int; KeyInfoT = llvm::DenseMapInfo<unsigned int>; BucketT = llvm::detail::DenseMapPair<unsigned int, int>]' at /nix/store/j6ri9hih7lqnyyp1i6has8xwcvkiy3zj-llvm-21.1.1-dev/include/llvm/ADT/DenseMap.h:396:28,
       >     inlined from 'int ccls::{anonymous}::computeGuessScore(std::string_view, std::string_view)' at /build/source/src/project.cc:240:12,
       >     inlined from 'ccls::Project::Entry ccls::Project::findEntry(const std::string&, bool, bool)' at /build/source/src/project.cc:470:44:
       > /nix/store/j6ri9hih7lqnyyp1i6has8xwcvkiy3zj-llvm-21.1.1-dev/include/llvm/ADT/DenseMap.h:1216:18: warning: '*(const llvm::SmallDenseMap<unsigned int, int, 4, llvm::DenseMapInfo<unsigned int, void>, llvm::detail::DenseMapPair<unsigned int, int> >::LargeRep*)((char*)&m + offsetof(llvm::SmallDenseMap<unsigned int, int, 4, llvm::DenseMapInfo<unsigned int, void>, llvm::detail::DenseMapPair<unsigned int, int> >,llvm::SmallDenseMap<unsigned int, int, 4, llvm::DenseMapInfo<unsigned int, void>, llvm::detail::DenseMapPair<unsigned int, int> >::storage.llvm::AlignedCharArrayUnion<llvm::detail::DenseMapPair<unsigned int, int>[4], llvm::SmallDenseMap<unsigned int, int, 4, llvm::DenseMapInfo<unsigned int, void>, llvm::detail::DenseMapPair<unsigned int, int> >::LargeRep>::buffer[0])).llvm::SmallDenseMap<unsigned int, int>::LargeRep::NumBuckets' may be used uninitialized [-Wmaybe-uninitialized]
       >  1216 |     return Small ? InlineBuckets : getLargeRep()->NumBuckets;
       >       |            ~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
       > /build/source/src/project.cc: In member function 'ccls::Project::Entry ccls::Project::findEntry(const std::string&, bool, bool)':
       > /build/source/src/project.cc:235:38: note: 'm' declared here
       >   235 |   llvm::SmallDenseMap<unsigned, int> m;
       >       |                                      ^
       > make[2]: *** [CMakeFiles/ccls.dir/build.make:163: CMakeFiles/ccls.dir/src/indexer.cc.o] Error 1
       > make[2]: *** [CMakeFiles/ccls.dir/build.make:303: CMakeFiles/ccls.dir/src/sema_manager.cc.o] Error 1
       > make[2]: *** [CMakeFiles/ccls.dir/build.make:499: CMakeFiles/ccls.dir/src/messages/textDocument_completion.cc.o] Error 1
       > make[1]: *** [CMakeFiles/Makefile2:93: CMakeFiles/ccls.dir/all] Error 2
       > make: *** [Makefile:136: all] Error 2
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.9, NixOS, 25.11 (Xantusia), 25.11.20251002.7df7ff7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.94.0-dev-pre20251001-f1ef994
System type: x86_64-linux
Additional system types: aarch64-linux, i686-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/x/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/x/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/x/etc/xdg/nix/nix.conf:/home/x/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/x/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/x/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/livdlgb8s4zjk8749bdcw6nq5mg93p7d-lix-2.94.0-dev-pre20251001-f1ef994/share`
 - channels(root): `""`
 - nixpkgs: `/nix/store/9v6qa656sq3xc58vkxslqy646p0ajj61-source`

### Notify maintainers

@Mic92 @tobim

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
GitHub: https://github.com/NixOS/nixpkgs/issues/449588
