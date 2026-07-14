From: "ginkogruen" <ginkogruen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: odin on `aarch64-darwin`
Date: Tue, 14 Jul 2026 19:03:17 +0000
Message-ID: <541911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/541911
X-GitHub-Login: ginkogruen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

It does already fail on the latest `nixpkgs-unstable` but #541024 merged a few hours ago also fails.

So reproduction can be done with `nixpkgs-review`:
```
nix run 'nixpkgs#nixpkgs-review' -- pr 541024
```
### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output
```console
error: builder for '/nix/store/0ixz830yny558ny5j16g1y2xh8g4bq70-compiler-rt-libc-18.1.8.drv' failed with exit code 1;
       last 25 log lines:
       > In file included from /nix/store/aw4j0rmdz7vh3rrqjyrxmlfcqyyzhxm9-libcxx-21.1.6+apple-sdk-26.5/include/c++/v1/__algorithm/nth_element.h:15:
       > In file included from /nix/store/aw4j0rmdz7vh3rrqjyrxmlfcqyyzhxm9-libcxx-21.1.6+apple-sdk-26.5/include/c++/v1/__algorithm/sort.h:20:
       > /nix/store/aw4j0rmdz7vh3rrqjyrxmlfcqyyzhxm9-libcxx-21.1.6+apple-sdk-26.5/include/c++/v1/__bit/bit_log2.h:28:44: error: no matching function for call to '__countl_zero'
       >    28 |   return numeric_limits<_Tp>::digits - 1 - std::__countl_zero(__t);
       >       |                                            ^~~~~~~~~~~~~~~~~~
       > /nix/store/aw4j0rmdz7vh3rrqjyrxmlfcqyyzhxm9-libcxx-21.1.6+apple-sdk-26.5/include/c++/v1/__algorithm/sort.h:867:44: note: in instantiation of function template specialization 'std::__bit_log2<unsigned long>' requested here
       >   867 |   difference_type __depth_limit = 2 * std::__bit_log2(std::__to_unsigned_like(__last - __first));
       >       |                                            ^
       > /nix/store/aw4j0rmdz7vh3rrqjyrxmlfcqyyzhxm9-libcxx-21.1.6+apple-sdk-26.5/include/c++/v1/__algorithm/sort.h:937:10: note: in instantiation of function template specialization 'std::__sort_dispatch<std::_ClassicAlgPolicy, fuzzer::SizedFile *, std::__less<void, void>>' requested here
       >   937 |     std::__sort_dispatch<_AlgPolicy>(std::__unwrap_iter(__first), std::__unwrap_iter(__last), __comp);
       >       |          ^
       > /nix/store/aw4j0rmdz7vh3rrqjyrxmlfcqyyzhxm9-libcxx-21.1.6+apple-sdk-26.5/include/c++/v1/__algorithm/sort.h:945:8: note: in instantiation of function template specialization 'std::__sort_impl<std::_ClassicAlgPolicy, std::__wrap_iter<fuzzer::SizedFile *>, std::__less<void, void>>' requested here
       >   945 |   std::__sort_impl<_ClassicAlgPolicy>(std::move(__first), std::move(__last), __comp);
       >       |        ^
       > /nix/store/aw4j0rmdz7vh3rrqjyrxmlfcqyyzhxm9-libcxx-21.1.6+apple-sdk-26.5/include/c++/v1/__algorithm/sort.h:951:8: note: in instantiation of function template specialization 'std::sort<std::__wrap_iter<fuzzer::SizedFile *>, std::__less<void, void>>' requested here
       >   951 |   std::sort(__first, __last, __less<>());
       >       |        ^
       > /nix/var/nix/b/6gw9b3x9vrv11rcyj1r5par47l/compiler-rt-src-18.1.8/compiler-rt/lib/fuzzer/FuzzerFork.cpp:207:10: note: in instantiation of function template specialization 'std::sort<std::__wrap_iter<fuzzer::SizedFile *>>' requested here
       >   207 |     std::sort(TempFiles.begin(), TempFiles.end());
       >       |          ^
       > /nix/store/aw4j0rmdz7vh3rrqjyrxmlfcqyyzhxm9-libcxx-21.1.6+apple-sdk-26.5/include/c++/v1/__bit/countl.h:26:57: note: candidate template ignored: substitution failure [with _Tp = unsigned long]
       >    26 | _LIBCPP_HIDE_FROM_ABI _LIBCPP_CONSTEXPR_SINCE_CXX14 int __countl_zero(_Tp __t) _NOEXCEPT {
       >       |                                                         ^
       > 11 errors generated.
       > ninja: build stopped: subcommand failed.
       For full logs, run:
              nix log /nix/store/0ixz830yny558ny5j16g1y2xh8g4bq70-compiler-rt-libc-18.1.8.drv
error: 1 dependencies of derivation '/nix/store/9rfnahw07pkld01p5ssdvr3lpwdgndbl-clang-wrapper-18.1.8.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ij6jkgzpf9vgwws05iib23z292j1jzdp-stdenv-darwin.drv' failed to build
error: 2 dependencies of derivation '/nix/store/f8y1r10j3ywfc04vrq9dmjsy13wp3frw-odin-dev-2026-07a.drv' failed to build
error: 1 dependencies of derivation '/nix/store/58ff7nrzsx3i29q0zh0lc6wj38ihz4mj-ols-dev-2026-05.drv' failed to build
error: 2 dependencies of derivation '/nix/store/zqccwpbwlnqnyfdj44kfrijc6lbhi5qk-review-shell.drv' failed to build
```
### Additional context

_No response_

### System metadata

fetching path input 'path:/nix/store/r66anqkjwpgyxqlkjpi4rwld2jxkyvm6-source'
 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.5.0, macOS 26.5.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Lix, like Nix) 2.95.2
System type: aarch64-darwin
Additional system types: aarch64-darwin, x86_64-darwin
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /Users/ginkogruen/.config/nix/nix.conf:/Users/ginkogruen/.nix-profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/ginkogruen/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/zardbffs97m6avz29gcl6g8pzqyh6pwd-lix-2.95.2/share`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/r66anqkjwpgyxqlkjpi4rwld2jxkyvm6-source`

### Notify maintainers

@Astavie
@atomicptr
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
GitHub: https://github.com/NixOS/nixpkgs/issues/541911
