From: "theunpleasantowl" <theunpleasantowl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: rpcs3
Date: Mon, 17 Nov 2025 16:11:29 +0000
Message-ID: <462611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/462611
X-GitHub-Login: theunpleasantowl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

Simply attempt to build the derivation:
e.g. `nix build -L nixpkgs#rpcs3`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/313970176

### Relevant log output
```console
rpcs3> make[1]: *** [CMakeFiles/Makefile2:1160: rpcs3/Emu/CMakeFiles/rpcs3_emu.dir/all] Error 2
rpcs3> make: *** [Makefile:136: all] Error 2
error: Cannot build '/nix/store/89q0x5iy2ngpf47mvnlhk7zzrpx16h4b-rpcs3-0.0.38.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/s2hvk535pbvxksrgmcrqan80pbrnl2dq-rpcs3-0.0.38
       Last 25 log lines:
       >   712 |                         old.m_val.raw() = m_val.exchange(to_val(std::exchange(r.m_ptr, nullptr)));
       >       |                                           ~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
       > /build/source/rpcs3/Emu/../../Utilities/Config.h:605:14:   required from here
       >   605 |                         m_value = def;
       >       |                                   ^~~
       > /build/source/rpcs3/Emu/../util/atomic.hpp:1014:90: warning: dereferencing type-punned pointer might break strict-aliasing rules [-Wstrict-aliasing]
       >  1014 |                 return std::bit_cast<T>(__sync_lock_test_and_set(reinterpret_cast<u128*>(&dest), std::bit_cast<u128>(value)));
       >       |                                                                                          ^~~~~
       > In file included from /build/source/rpcs3/Emu/../stdafx.h:4,
       >                  from /build/source/rpcs3/Emu/Cell/Modules/cellGem.cpp:1:
       > /build/source/rpcs3/Emu/../util/atomic.hpp: In instantiation of 'static T atomic_storage<T, 16>::exchange(T&, T) [with T = stx::atomic_ptr<std::__cxx11::basic_string<char> >::fat_ptr]':
       > /build/source/rpcs3/Emu/../util/atomic.hpp:1339:40:   required from 'atomic_t<T, Align>::type atomic_t<T, Align>::exchange(const type&) [with T = stx::atomic_ptr<std::__cxx11::basic_string<char> >::fat_ptr; long unsigned int Align = 16; type = stx::atomic_ptr<std::__cxx11::basic_string<char> >::fat_ptr]'
       >  1339 |                 return atomic_storage<type>::exchange(m_data, rhs);
       >       |                        ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~
       > /build/source/rpcs3/Emu/../util/shared_ptr.hpp:712:36:   required from 'stx::atomic_ptr<T>& stx::atomic_ptr<T>::operator=(std::remove_cv_t<_Tp>) requires !(is_stx_pointer<T>) [with T = std::__cxx11::basic_string<char>; std::remove_cv_t<_Tp> = std::__cxx11::basic_string<char>]'
       >   712 |                         old.m_val.raw() = m_val.exchange(to_val(std::exchange(r.m_ptr, nullptr)));
       >       |                                           ~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
       > /build/source/rpcs3/Emu/../../Utilities/Config.h:605:14:   required from here
       >   605 |                         m_value = def;
       >       |                                   ^~~
       > /build/source/rpcs3/Emu/../util/atomic.hpp:1014:90: warning: dereferencing type-punned pointer might break strict-aliasing rules [-Wstrict-aliasing]
       >  1014 |                 return std::bit_cast<T>(__sync_lock_test_and_set(reinterpret_cast<u128*>(&dest), std::bit_cast<u128>(value)));
       >       |                                                                                          ^~~~~
       > make[1]: *** [CMakeFiles/Makefile2:1160: rpcs3/Emu/CMakeFiles/rpcs3_emu.dir/all] Error 2
       > make: *** [Makefile:136: all] Error 2
       For full logs, run:
         nix log /nix/store/89q0x5iy2ngpf47mvnlhk7zzrpx16h4b-rpcs3-0.0.38.drv
```
### Additional context

Likely related to https://github.com/NixOS/nixpkgs/issues/445447

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.7, NixOS, 25.11 (Xantusia), 25.11.20251116.50a96ed`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/qjg5hnnkydk3mri5k6rydhj08x9s7xya-source`

### Notify maintainers

@abbradar @neonfuz @ilian @vs49688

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
GitHub: https://github.com/NixOS/nixpkgs/issues/462611
