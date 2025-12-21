From: "yipengsun" <yipengsun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ninja: failed to build simple C++ programs on macOS
Date: Sun, 21 Dec 2025 14:13:27 +0000
Message-ID: <472963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/472963
X-GitHub-Login: yipengsun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

In a minimal devShell with `cmake+ninja` on macOS, I'm building a C++ program w/ only STL dependencies. I got the following error:

Build error
```
-- Configuring done (0.0s)
-- Generating done (0.0s)
-- Build files have been written to: /Users/syp/src/test-nix-debug-cpp/build/Debug
[2/3] Building CXX object CMakeFiles/main.dir/main.cpp.o
FAILED: [code=1] CMakeFiles/main.dir/main.cpp.o
/nix/store/qk20nysrc2170f1mal5k6r0axqn6jmfj-clang-wrapper-21.1.2/bin/clang++   -g -O0 -std=c++20 -arch arm64 -isysroot /nix/store/npzkc6q10x37mb969v8c19klfsghb70l-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk -mmacosx-version-min=14.0 -MD -MT CMakeFiles/main.dir/main.cpp.o -MF CMakeFiles/main.dir/main.cpp.o.d @CMakeFiles/main.dir/main.cpp.o.modmap -o CMakeFiles/main.dir/main.cpp.o -c /Users/syp/src/test-nix-debug-cpp/main.cpp
In file included from /Users/syp/src/test-nix-debug-cpp/main.cpp:1:
In file included from /nix/store/4x9yh33p02ki7b2pk7jsqvdkikwa1rd2-libcxx-21.1.2-dev/include/c++/v1/exception:84:
In file included from /nix/store/4x9yh33p02ki7b2pk7jsqvdkikwa1rd2-libcxx-21.1.2-dev/include/c++/v1/__exception/exception_ptr.h:19:
In file included from /nix/store/4x9yh33p02ki7b2pk7jsqvdkikwa1rd2-libcxx-21.1.2-dev/include/c++/v1/cstdlib:90:
In file included from /nix/store/4x9yh33p02ki7b2pk7jsqvdkikwa1rd2-libcxx-21.1.2-dev/include/c++/v1/stdlib.h:89:
/nix/store/1a05xixrdmk175drdln3w047x3dxfr7l-libcxx-19.1.2+apple-sdk-15.5/include/c++/v1/stdlib.h:113:1: error: unknown type name '_LIBCPP_NODISCARD'
  113 | _LIBCPP_NODISCARD inline _LIBCPP_HIDE_FROM_ABI long abs(long __x) _NOEXCEPT { return __builtin_labs(__x); }
      | ^
/nix/store/1a05xixrdmk175drdln3w047x3dxfr7l-libcxx-19.1.2+apple-sdk-15.5/include/c++/v1/stdlib.h:114:1: error: unknown type name '_LIBCPP_NODISCARD'
  114 | _LIBCPP_NODISCARD inline _LIBCPP_HIDE_FROM_ABI long long abs(long long __x) _NOEXCEPT { return __builtin_llabs(__x); }
      | ^
/nix/store/1a05xixrdmk175drdln3w047x3dxfr7l-libcxx-19.1.2+apple-sdk-15.5/include/c++/v1/stdlib.h:117:1: error: unknown type name '_LIBCPP_NODISCARD'
  117 | _LIBCPP_NODISCARD inline _LIBCPP_HIDE_FROM_ABI float abs(float __lcpp_x) _NOEXCEPT {
      | ^
/nix/store/1a05xixrdmk175drdln3w047x3dxfr7l-libcxx-19.1.2+apple-sdk-15.5/include/c++/v1/stdlib.h:121:1: error: unknown type name '_LIBCPP_NODISCARD'
  121 | _LIBCPP_NODISCARD inline _LIBCPP_HIDE_FROM_ABI double abs(double __lcpp_x) _NOEXCEPT {
      | ^
/nix/store/1a05xixrdmk175drdln3w047x3dxfr7l-libcxx-19.1.2+apple-sdk-15.5/include/c++/v1/stdlib.h:125:1: error: unknown type name '_LIBCPP_NODISCARD'
  125 | _LIBCPP_NODISCARD inline _LIBCPP_HIDE_FROM_ABI long double abs(long double __lcpp_x) _NOEXCEPT {
      | ^
In file included from /Users/syp/src/test-nix-debug-cpp/main.cpp:2:
In file included from /nix/store/4x9yh33p02ki7b2pk7jsqvdkikwa1rd2-libcxx-21.1.2-dev/include/c++/v1/iostream:45:
In file included from /nix/store/4x9yh33p02ki7b2pk7jsqvdkikwa1rd2-libcxx-21.1.2-dev/include/c++/v1/ios:228:
In file included from /nix/store/4x9yh33p02ki7b2pk7jsqvdkikwa1rd2-libcxx-21.1.2-dev/include/c++/v1/__locale:17:
In file included from /nix/store/4x9yh33p02ki7b2pk7jsqvdkikwa1rd2-libcxx-21.1.2-dev/include/c++/v1/__locale_dir/locale_base_api.h:115:
In file included from /nix/store/4x9yh33p02ki7b2pk7jsqvdkikwa1rd2-libcxx-21.1.2-dev/include/c++/v1/__locale_dir/support/apple.h:18:
In file included from /nix/store/4x9yh33p02ki7b2pk7jsqvdkikwa1rd2-libcxx-21.1.2-dev/include/c++/v1/__locale_dir/support/bsd_like.h:23:
In file included from /nix/store/4x9yh33p02ki7b2pk7jsqvdkikwa1rd2-libcxx-21.1.2-dev/include/c++/v1/wchar.h:116:
In file included from /nix/store/1a05xixrdmk175drdln3w047x3dxfr7l-libcxx-19.1.2+apple-sdk-15.5/include/c++/v1/wchar.h:127:
In file included from /nix/store/npzkc6q10x37mb969v8c19klfsghb70l-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/wchar.h:92:
/nix/store/npzkc6q10x37mb969v8c19klfsghb70l-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/_wctype.h:53:24: error: use of undeclared identifier '_CTYPE_A'
   53 |         return (__istype(_wc, _CTYPE_A|_CTYPE_D));
      |                               ^~~~~~~~
/nix/store/npzkc6q10x37mb969v8c19klfsghb70l-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/_wctype.h:53:33: error: use of undeclared identifier '_CTYPE_D'
   53 |         return (__istype(_wc, _CTYPE_A|_CTYPE_D));
      |                                        ^~~~~~~~
/nix/store/npzkc6q10x37mb969v8c19klfsghb70l-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/_wctype.h:59:24: error: use of undeclared identifier '_CTYPE_A'
   59 |         return (__istype(_wc, _CTYPE_A));
      |                               ^~~~~~~~
/nix/store/npzkc6q10x37mb969v8c19klfsghb70l-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/_wctype.h:65:24: error: use of undeclared identifier '_CTYPE_C'
   65 |         return (__istype(_wc, _CTYPE_C));
      |                               ^~~~~~~~
/nix/store/npzkc6q10x37mb969v8c19klfsghb70l-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/_wctype.h:71:10: error: use of undeclared identifier '__istype'
   71 |         return (__istype(_wc, _charclass));
      |                 ^~~~~~~~
/nix/store/npzkc6q10x37mb969v8c19klfsghb70l-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/_wctype.h:77:25: error: use of undeclared identifier '_CTYPE_D'
   77 |         return (__isctype(_wc, _CTYPE_D));
      |                                ^~~~~~~~
/nix/store/npzkc6q10x37mb969v8c19klfsghb70l-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/_wctype.h:83:24: error: use of undeclared identifier '_CTYPE_G'
   83 |         return (__istype(_wc, _CTYPE_G));
      |                               ^~~~~~~~
/nix/store/npzkc6q10x37mb969v8c19klfsghb70l-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/_wctype.h:89:24: error: use of undeclared identifier '_CTYPE_L'
   89 |         return (__istype(_wc, _CTYPE_L));
      |                               ^~~~~~~~
/nix/store/npzkc6q10x37mb969v8c19klfsghb70l-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/_wctype.h:95:24: error: use of undeclared identifier '_CTYPE_R'
   95 |         return (__istype(_wc, _CTYPE_R));
      |                               ^~~~~~~~
/nix/store/npzkc6q10x37mb969v8c19klfsghb70l-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/_wctype.h:101:24: error: use of undeclared identifier '_CTYPE_P'
  101 |         return (__istype(_wc, _CTYPE_P));
      |                               ^~~~~~~~
/nix/store/npzkc6q10x37mb969v8c19klfsghb70l-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/_wctype.h:107:24: error: use of undeclared identifier '_CTYPE_S'
  107 |         return (__istype(_wc, _CTYPE_S));
      |                               ^~~~~~~~
/nix/store/npzkc6q10x37mb969v8c19klfsghb70l-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/_wctype.h:113:24: error: use of undeclared identifier '_CTYPE_U'
  113 |         return (__istype(_wc, _CTYPE_U));
      |                               ^~~~~~~~
/nix/store/npzkc6q10x37mb969v8c19klfsghb70l-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/_wctype.h:119:25: error: use of undeclared identifier '_CTYPE_X'
  119 |         return (__isctype(_wc, _CTYPE_X));
      |                                ^~~~~~~~
/nix/store/npzkc6q10x37mb969v8c19klfsghb70l-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/_wctype.h:125:17: error: use of undeclared identifier '__tolower'; did you mean 'towlower'?
  125 |         return (__tolower(_wc));
      |                 ^~~~~~~~~
/nix/store/npzkc6q10x37mb969v8c19klfsghb70l-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/_wctype.h:123:1: note: 'towlower' declared here
  123 | towlower(wint_t _wc)
      | ^
fatal error: too many errors emitted, stopping now [-ferror-limit=]
20 errors generated.
ninja: build stopped: subcommand failed.
```
If I switch to the `make` generator, and remove the following line:
```bash
export NIX_CFLAGS_COMPILE="-isystem ${lib.getDev pkgs.libcxx}/include/c++/v1 $NIX_CFLAGS_COMPILE"
```
The program builds fine.

### Steps to reproduce

Here's my reproducer: https://github.com/yipengsun/test-nix-debug-cpp

After cloning it, run `nix develop -c B`

### Expected behaviour

The program should build.

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

Initially, `clang-scan-deps` failed to find any STL headers, so I have to add:
```nix
              ${lib.optionalString pkgs.stdenv.cc.isClang ''
                export NIX_CFLAGS_COMPILE="-isystem ${lib.getDev pkgs.libcxx}/include/c++/v1 $NIX_CFLAGS_COMPILE"
              ''}
```
as suggested in https://github.com/NixOS/nixpkgs/issues/452260

I noticed that there's a lot of paths in `NIX_CFLAGS_COMPILE`:
```
-isystem /nix/store/4x9yh33p02ki7b2pk7jsqvdkikwa1rd2-libcxx-21.1.2-dev/include/c++/v1  -frandom-seed=4dgi4apjmc -isystem /nix/store/1a05xixrdmk175drdln3w047x3dxfr7l-libcxx-19.1.2+apple-sdk-15.5/include -fmacro-prefix-map=/nix/store/1a05xixrdmk175drdln3w047x3dxfr7l-libcxx-19.1.2+apple-sdk-15.5=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libcxx-19.1.2+apple-sdk-15.5 -isystem /nix/store/nmphg2wj8almcssbm8wgzd34q0bmv4c2-compiler-rt-libc-21.1.2-dev/include -fmacro-prefix-map=/nix/store/nmphg2wj8almcssbm8wgzd34q0bmv4c2-compiler-rt-libc-21.1.2-dev=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-compiler-rt-libc-21.1.2-dev -isystem /nix/store/rvkc8nrx76dgdbfai2ib0fy9f55rlycg-lldb-21.1.2-dev/include -fmacro-prefix-map=/nix/store/rvkc8nrx76dgdbfai2ib0fy9f55rlycg-lldb-21.1.2-dev=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-lldb-21.1.2-dev -isystem /nix/store/wwhxjbysdz2nlzggimqwwf5jpmz3lq4g-libiconv-109.100.2-dev/include -fmacro-prefix-map=/nix/store/wwhxjbysdz2nlzggimqwwf5jpmz3lq4g-libiconv-109.100.2-dev=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libiconv-109.100.2-dev -isystem /nix/store/z7nvv4i2bj0qizr09ghp7wd4dj9n95r2-libresolv-91-dev/include -fmacro-prefix-map=/nix/store/z7nvv4i2bj0qizr09ghp7wd4dj9n95r2-libresolv-91-dev=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libresolv-91-dev -isystem /nix/store/xa9fcilmkxzpfdqn4bb7biqcxl2qmxi7-libsbuf-14.1.0-dev/include -fmacro-prefix-map=/nix/store/xa9fcilmkxzpfdqn4bb7biqcxl2qmxi7-libsbuf-14.1.0-dev=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libsbuf-14.1.0-dev -isystem /nix/store/1a05xixrdmk175drdln3w047x3dxfr7l-libcxx-19.1.2+apple-sdk-15.5/include -fmacro-prefix-map=/nix/store/1a05xixrdmk175drdln3w047x3dxfr7l-libcxx-19.1.2+apple-sdk-15.5=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libcxx-19.1.2+apple-sdk-15.5 -isystem /nix/store/nmphg2wj8almcssbm8wgzd34q0bmv4c2-compiler-rt-libc-21.1.2-dev/include -fmacro-prefix-map=/nix/store/nmphg2wj8almcssbm8wgzd34q0bmv4c2-compiler-rt-libc-21.1.2-dev=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-compiler-rt-libc-21.1.2-dev -isystem /nix/store/rvkc8nrx76dgdbfai2ib0fy9f55rlycg-lldb-21.1.2-dev/include -fmacro-prefix-map=/nix/store/rvkc8nrx76dgdbfai2ib0fy9f55rlycg-lldb-21.1.2-dev=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-lldb-21.1.2-dev -isystem /nix/store/wwhxjbysdz2nlzggimqwwf5jpmz3lq4g-libiconv-109.100.2-dev/include -fmacro-prefix-map=/nix/store/wwhxjbysdz2nlzggimqwwf5jpmz3lq4g-libiconv-109.100.2-dev=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libiconv-109.100.2-dev -isystem /nix/store/z7nvv4i2bj0qizr09ghp7wd4dj9n95r2-libresolv-91-dev/include -fmacro-prefix-map=/nix/store/z7nvv4i2bj0qizr09ghp7wd4dj9n95r2-libresolv-91-dev=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libresolv-91-dev -isystem /nix/store/xa9fcilmkxzpfdqn4bb7biqcxl2qmxi7-libsbuf-14.1.0-dev/include -fmacro-prefix-map=/nix/store/xa9fcilmkxzpfdqn4bb7biqcxl2qmxi7-libsbuf-14.1.0-dev=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libsbuf-14.1.0-dev
```
### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.2.0, macOS 26.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/3x4zykgw2993df9a4l3dqcl7la79f4hf-source`

### Are you using nix-darwin?

Yes, I am using nix-darwin.

### Notify maintainers

@thoughtpolice @bjornfor

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+darwin%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/472963
