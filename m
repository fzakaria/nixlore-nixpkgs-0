From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pkgsCross.x86_64-freebsd.pkgsStatic.ghc: fix build
Date: Fri, 19 Dec 2025 11:51:38 +0000
Message-ID: <472361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472361
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd like to cross compile static haskell binaries for FreeBSD - but right now the compiler doesn't even build.

Still work in progress, it doesn't build, yet. I did make it past the first configure error though.

Now, I am facing this:
```
checking C++ standard library flavour... In file included from actest.cpp:1:
In file included from /nix/store/z1d5f8v9qv1anhmczx0zrh4fx4qgz7zz-libcxx-static-x86_64-unknown-freebsd-21.1.2-dev/include/c++/v1/iostream:45:
In file included from /nix/store/z1d5f8v9qv1anhmczx0zrh4fx4qgz7zz-libcxx-static-x86_64-unknown-freebsd-21.1.2-dev/include/c++/v1/ios:228:
In file included from /nix/store/z1d5f8v9qv1anhmczx0zrh4fx4qgz7zz-libcxx-static-x86_64-unknown-freebsd-21.1.2-dev/include/c++/v1/__locale:19:
In file included from /nix/store/z1d5f8v9qv1anhmczx0zrh4fx4qgz7zz-libcxx-static-x86_64-unknown-freebsd-21.1.2-dev/include/c++/v1/__memory/shared_count.h:14:
In file included from /nix/store/z1d5f8v9qv1anhmczx0zrh4fx4qgz7zz-libcxx-static-x86_64-unknown-freebsd-21.1.2-dev/include/c++/v1/typeinfo:390:
/nix/store/z1d5f8v9qv1anhmczx0zrh4fx4qgz7zz-libcxx-static-x86_64-unknown-freebsd-21.1.2-dev/include/c++/v1/cstddef:45:5: error: <cstddef> tried including <stddef.h> but didn't find libc++'s <stddef.h> header.           This usually means that your header search paths are not configured properly.           The header search paths should contain the C++ Standard Library headers before           any C Standard Library, and you are probably using compiler flags that make that           not be the case.
   45 | #   error <cstddef> tried including <stddef.h> but didn't find libc++'s <stddef.h> header. \
      |     ^
```
I believe this is because `NIX_CFLAGS_COMPILE_FOR_TARGET` contains a one too many dependencies (reformatted for readability):
```
declare -x NIX_CFLAGS_COMPILE_FOR_TARGET="
  -isystem /nix/store/z1d5f8v9qv1anhmczx0zrh4fx4qgz7zz-libcxx-static-x86_64-unknown-freebsd-21.1.2-dev/include
  -fmacro-prefix-map=/nix/store/z1d5f8v9qv1anhmczx0zrh4fx4qgz7zz-libcxx-static-x86_64-unknown-freebsd-21.1.2-dev=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libcxx-static-x86_64-unknown-freebsd-21.1.2-dev
  -isystem /nix/store/9n75d9x41yp4wbfbax3y7h7ibwmwjynv-libcxxrt-static-x86_64-unknown-freebsd-15.0.0-dev/include
  -fmacro-prefix-map=/nix/store/9n75d9x41yp4wbfbax3y7h7ibwmwjynv-libcxxrt-static-x86_64-unknown-freebsd-15.0.0-dev=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libcxxrt-static-x86_64-unknown-freebsd-15.0.0-dev
  -isystem /nix/store/r2f5k4qbpi7jhc9x10fns9nii62vqy4s-include-static-x86_64-unknown-freebsd-15.0.0/include
  -fmacro-prefix-map=/nix/store/r2f5k4qbpi7jhc9x10fns9nii62vqy4s-include-static-x86_64-unknown-freebsd-15.0.0=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-include-static-x86_64-unknown-freebsd-15.0.0
  -isystem /nix/store/8mqmvzaq7rhd61a5gpxkf4ynjcjlpsv6-libffi-static-x86_64-unknown-freebsd-3.5.2-dev/include
  -fmacro-prefix-map=/nix/store/8mqmvzaq7rhd61a5gpxkf4ynjcjlpsv6-libffi-static-x86_64-unknown-freebsd-3.5.2-dev=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-static-x86_64-unknown-freebsd-3.5.2-dev
  -isystem /nix/store/yjkv8lb2l3gb6p6wnrzddg466rljl86k-libc-iconv-15.0.0/include -fmacro-prefix-map=/nix/store/yjkv8lb2l3gb6p6wnrzddg466rljl86k-libc-iconv-15.0.0=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libc-iconv-15.0.0
"
```
The libcxx-static (and probably libcxxrt-static) are expected, I believe. I see similar things when I try `pkgsCross.gnu64.pkgsStatic.pkgsLLVM.haskell.packages.native-bignum.ghc912.hello` on aarch64-linux (which actually works!), so I think these come from the LLVM part.

The last two, i.e. libffi-static and libc-iconv are fine, too - they are just regular dependencies of GHC.

But the middle one, i.e. include-static seems to be the problem. It provides those headers mentioned in the error message - but it should not, because they are supposed to be added later via `nix-support/libcxx-cxxflags`, which provides the proper paths to `...libcxx-static-x86_64-unknown-freebsd-21.1.2-dev/include/c++/v1`.

I have no idea why the `include` thing is suddenly added here. It is FreeBSD specific, but it only seems to appear in the static case.

(my CC wrapper knowledge is close to zero, so this was already quite confusing to dig up for me)

cc @alyssais for static, @rhelmot for FreeBSD and @sternenseemann for GHC - any ideas?

## Things done

- Built on platform:
  - [ ] x86_64-freebsd
- Tested, as applicable:
  - [ ] pkgsCross.x86_64-freebsd.pkgsStatic.haskell.packages.native-bignum.ghc910.hello
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/472361
base-commit: ff58ce656f3e7a496264318cb1b6211d37c0542a
