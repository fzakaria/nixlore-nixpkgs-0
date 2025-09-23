From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: extractpdfmark
Date: Tue, 23 Sep 2025 07:41:29 +0000
Message-ID: <445437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445437
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

Build lilypond package

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/job/nixpkgs/trunk/extractpdfmark.aarch64-darwin

### Relevant log output
```console
error: builder for '/nix/store/2ryriwn8gpizina268j7q79g9ngi5cal-extractpdfmark-1.1.1.drv' failed with exit code 2;
       last 25 log lines:
       >       |                   ^
       > ./iconv_wrapper.hh:75:36: note: replace 'default' with 'delete'
       >    75 |     iconv& operator = (iconv &&) = default;
       >       |                                    ^~~~~~~
       >       |                                    delete
       > 1 warning generated.
       > clang++ -std=c++11  -g -O2   -L./poppler-cpp  -o extractpdfmark main.o output-pdfmark.o encodename.o utf16.o utf8.o    -lextractpdfmark-poppler-cpp -L/nix/store/pnjbwm0gwjdkc18hkm8vm1nhzwqxhinb-poppler-glib-25.07.0/lib -lpoppler-cpp
       > Undefined symbols for architecture arm64:
       >   "_iconv", referenced from:
       >       iconv_wrapper::iconv::do_iconv(std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>*, char const*, unsigned long*, unsigned long*) in utf8.o
       >      (maybe you meant: iconv_wrapper::iconv::do_iconv(std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>*, char const*, unsigned long*, unsigned long*))
       >   "_iconv_close", referenced from:
       >       is_utf8(std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>> const&) in utf8.o
       >       iconv_wrapper::iconv::~iconv() in utf8.o
       >   "_iconv_open", referenced from:
       >       iconv_wrapper::iconv::iconv(std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>> const&, std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>> const&) in utf8.o
       > ld: symbol(s) not found for architecture arm64
       > clang++: error: linker command failed with exit code 1 (use -v to see invocation)
       > make[3]: *** [Makefile:484: extractpdfmark] Error 1
       > make[3]: Leaving directory '/nix/var/nix/builds/nix-build-extractpdfmark-1.1.1.drv-0/b/source/src'
       > make[2]: *** [Makefile:525: all-recursive] Error 1
       > make[2]: Leaving directory '/nix/var/nix/builds/nix-build-extractpdfmark-1.1.1.drv-0/b/source/src'
       > make[1]: *** [Makefile:471: all-recursive] Error 1
       > make[1]: Leaving directory '/nix/var/nix/builds/nix-build-extractpdfmark-1.1.1.drv-0/b/source'
       > make: *** [Makefile:391: all] Error 2
       For full logs, run 'nix log /nix/store/2ryriwn8gpizina268j7q79g9ngi5cal-extractpdfmark-1.1.1.drv'.
error: 1 dependencies of derivation '/nix/store/38c4yv91fi8f0zlvfwijahjhqcmlm7f7-lilypond-2.25.27.drv' failed to build
```
### Additional context

_No response_

### System metadata
```
fetching path input 'path:/nix/store/fjazckkmr01ss4ax3kay22w8iwaajdgd-source'
 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.5.0, macOS 15.5`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Lix, like Nix) 2.93.3
System type: aarch64-darwin
Additional system types: x86_64-darwin
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /Users/lexi/.config/nix/nix.conf:/Users/lexi/.nix-profile/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/rdqwddzzwrlfzqz65bgjaylrdcin9yw9-lix-2.93.3/share`
 - nixpkgs: `/nix/store/fjazckkmr01ss4ax3kay22w8iwaajdgd-source`
```
### Notify maintainers

---

cc @samueltardieu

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
GitHub: https://github.com/NixOS/nixpkgs/issues/445437
