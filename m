From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Build_failure:_rocmPackages.{hipblaslt,composable=5Fkernel,?= =?utf-8?q?=E2=80=A6}_due_to_GCC_15_update_and_glibcxx_assert_in_device_co?= =?utf-8?q?de?=
Date: Sun, 07 Dec 2025 22:26:38 +0000
Message-ID: <468809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/468809
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05) (staging)

### Steps to reproduce

Build rocmPackages.hipblaslt in staging post GCC 15 bump (#440456)

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output
```console
/nix/store/bn3pgdghba8pb1lwf2c4ykrd5z2477f3-gcc-prefix/include/c++/array:219:2: error: reference to __host__ function '__glibcxx_assert_fail' in __host__ __device__ function
  219 |         __glibcxx_requires_subscript(__n);
      |         ^
/nix/store/bn3pgdghba8pb1lwf2c4ykrd5z2477f3-gcc-prefix/include/c++/debug/assertions.h:39:3: note: expanded from macro '__glibcxx_requires_subscript'
   39 |   __glibcxx_assert(_N < this->size())
      |   ^
/nix/store/bn3pgdghba8pb1lwf2c4ykrd5z2477f3-gcc-prefix/include/c++/x86_64-unknown-linux-gnu/bits/c++config.h:658:12: note: expanded from macro '__glibcxx_assert'
  658 |       std::__glibcxx_assert_fail();                                     \
      |            ^
/build/source/projects/hipblaslt/clients/common/src/hipblaslt_init_device.cpp:135:20: note: called by 'operator()'
  135 |             return rand_nans[pseudo_random_device(idx) % rand_nans.size()];
      |                    ^
/build/source/projects/hipblaslt/clients/common/src/hipblaslt_init_device.cpp:39:27: note: called by 'fill_kernel<signed char, (lambda at /build/source/projects/hipblaslt/clients/common/src/hipblaslt_init_device.cpp:134:55)>'
   39 |         A[idx + offset] = f(idx + offset);
      |                           ^
/nix/store/bn3pgdghba8pb1lwf2c4ykrd5z2477f3-gcc-prefix/include/c++/x86_64-unknown-linux-gnu/bits/c++config.h:652:3: note: '__glibcxx_assert_fail' declared here
  652 |   __glibcxx_assert_fail()
      |   ^
10 errors generated when compiling for gfx90a.
```
### Additional context

I'm not sure what to do about this. I think it's related to GCC 15 changes to assertions. Haven't investigated fully, raising because this is going to be a big problem soon and I'm not sure I'll manage to track it down properly or propose a good fix.

If we could force the __glibcxx_assert def checks to fall through to the noop `# define __glibcxx_assert(cond)` it should be fine? But I'm quite confused as code with similar intent seems to have been around since GCC 14 and that worked.

It was changed in 15 in https://github.com/gcc-mirror/gcc/commit/73e5d2f87c257c2c12ee72fd4de9bdbb6a8e1aa9 but I don't think removing an expect should make it error.

c++config.h:
```
#if defined(_GLIBCXX_ASSERTIONS)
// When _GLIBCXX_ASSERTIONS is defined we enable runtime assertion checks.
// These checks will also be done during constant evaluation.
# define __glibcxx_assert(cond)						\
  do {									\
    if (__builtin_expect(!bool(cond), false))				\
      _GLIBCXX_ASSERT_FAIL(cond);					\
  } while (false)
#elif _GLIBCXX_HAVE_IS_CONSTANT_EVALUATED
// _GLIBCXX_ASSERTIONS is not defined, so assertions checks are only enabled
// during constant evaluation. This ensures we diagnose undefined behaviour
// in constant expressions.
namespace std
{
  __attribute__((__always_inline__,__visibility__("default")))
  inline void
  __glibcxx_assert_fail()
  { }
}
# define __glibcxx_assert(cond)						\
  do {									\
    if (std::__is_constant_evaluated() && !bool(cond))			\
      std::__glibcxx_assert_fail();					\
  } while (false)
#else
// _GLIBCXX_ASSERTIONS is not defined and __is_constant_evaluated() doesn't
// work so don't check any assertions.
# define __glibcxx_assert(cond)
#endif
```
If we don't find a good solution hacking the ROCm LLVM GCC prefix that's created in https://github.com/NixOS/nixpkgs/blob/89490600097571e5bb2183649dc619799aad561e/pkgs/development/rocm-modules/6/llvm/default.nix#L75 to patch `c++config.h` should be an option. very very jank :c

Related upstream issue: https://github.com/ROCm/ROCm/issues/5338

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.58, NixOS, 26.05 (Yarara), 26.05`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.32.4`
 - nixpkgs: `/nix/store/8sfq76vc3nna988lgf2mjbh3r3dz0q1i-source`

### Notify maintainers

cc @NixOS/rocm @fabianhjr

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
GitHub: https://github.com/NixOS/nixpkgs/issues/468809
