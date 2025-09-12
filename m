From: "michelealbrigo" <michelealbrigo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: davinci-resolve (failure to build tbb)
Date: Fri, 12 Sep 2025 16:31:31 +0000
Message-ID: <442409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/442409
X-GitHub-Login: michelealbrigo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce
```
config = {
    environment = {
      systemPackages = with pkgs; [
        davinci-resolve
      ];
    };
  };
```
### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output
```console
error: builder for '/nix/store/4xhziip9kpgmqchf9ykap8dd85kf58s2-tbb-2020.3.3.drv' failed with exit code 2;
       last 25 log lines:
       > ../../src/tbb/scheduler.cpp:716:54:   required from here
       >   716 |     my_arena->advertise_new_work<arena::work_spawned>();
       >       |     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~
       > ../../include/tbb/atomic.h:573:12: warning: casting 'bool' to 'tbb::atomic<bool>&' does not use 'constexpr tbb::atomic<T>::atomic(T) [with T = bool]' [-Wcast-user-defined]
       >   573 |     return (atomic<T>&)t;
       >       |            ^~~~~~~~~~~~~
       > ../../include/tbb/atomic.h: In instantiation of 'tbb::atomic<T>& tbb::internal::as_atomic(T&) [with T = int]':
       > ../../src/tbb/mailbox.h:68:27:   required from 'tbb::task* tbb::internal::task_proxy::extract_task() [with int from_bit = 1]'
       >    68 |             if ( as_atomic(task_and_tag).compare_and_swap(cleaner_bit, tat) == tat ) {
       >       |                  ~~~~~~~~~^~~~~~~~~~~~~~
       > ../../src/tbb/scheduler.cpp:987:57:   required from here
       >   987 |     if ( task *t = tp.extract_task<task_proxy::pool_bit>() ) {
       >       |                    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~
       > ../../include/tbb/atomic.h:573:12: warning: casting 'int' to 'tbb::atomic<int>&' does not use 'constexpr tbb::atomic<int>::atomic(int)' [-Wcast-user-defined]
       >   573 |     return (atomic<T>&)t;
       >       |            ^~~~~~~~~~~~~
       > ../../include/tbb/atomic.h: In instantiation of 'tbb::atomic<T>& tbb::internal::as_atomic(T&) [with T = task_proxy**]':
       > ../../src/tbb/mailbox.h:125:27:   required from here
       >   125 |             if ( as_atomic( my_last ).compare_and_swap( prev_ptr, &curr->next_in_mailbox ) == &curr->next_in_mailbox ) {
       >       |                  ~~~~~~~~~^~~~~~~~~~~
       > ../../include/tbb/atomic.h:573:12: warning: casting 'tbb::internal::task_proxy**' to 'tbb::atomic<tbb::internal::task_proxy**>&' does not use 'constexpr tbb::atomic<T*>::atomic(T*) [with T = tbb::internal::task_proxy*]' [-Wcast-user-defined]
       >   573 |     return (atomic<T>&)t;
       >       |            ^~~~~~~~~~~~~
       > make[1]: Leaving directory '/build/source/build/linux_ia32_gcc_cc14.3.0_libc2.40_kernel6.16.5_release'
       > make: *** [Makefile:29: tbb] Error 2
       For full logs, run:
         nix log /nix/store/4xhziip9kpgmqchf9ykap8dd85kf58s2-tbb-2020.3.3.drv
error (ignored): error: cannot unlink "/tmp/nix-build-curl-8.14.1.drv-0/build/curl-8.14.1": Directory not empty
error: 1 dependencies of derivation '/nix/store/cs95sc0diba2plk0azipin0xj11ld3i5-appimage-run-usr-multi.drv' failed to build
error: 1 dependencies of derivation '/nix/store/nb4m49yfvm20y5hmsy77w9h8wn0qmvnw-appimage-run-fhs.drv' failed to build
error: 1 dependencies of derivation '/nix/store/cxgk70gbq1hw6ym0x9nvn22jm4wz6zb0-appimage-run-init.drv' failed to build
error: 1 dependencies of derivation '/nix/store/h7jiwnx61imnwgzv08na13ajg2c4dbcs-appimage-run.drv' failed to build
error: 1 dependencies of derivation '/nix/store/1h9pbck3lzm1chc8h9ykbnqx2qvk5gky-davinci-resolve-20.0.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/whisd6v8p1q75mnaqgw51f6if3bi3zwi-davinci-resolve-20.0.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/7gp6r8s1zdd9kfxw7xriydxr0j3hzd3d-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/jxp2izf8b4j76lid7apvngjl1qk27m3f-nixos-system-tycho-station-25.11.20250910.ab0f360.drv' failed to build
```
### Additional context

Problems seems to be on package `tbb`

Can't see what's happening on Hydra, I get an error 500 there (maybe it's because davinci is a binary and should not be built?).

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.5, NixOS, 25.11 (Xantusia), 25.11.20250908.b599843`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - channels(root): `""`
 - nixpkgs: `/nix/store/5izw1shpjxb9qhlf67bx427cih5czj8w-source`

### Notify maintainers

@amarshall @jshcmpbll @orivej @XBagon
for tbb: @silvanshade @thoughtpolice @hesiod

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
GitHub: https://github.com/NixOS/nixpkgs/issues/442409
