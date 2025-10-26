From: "LucasFA" <LucasFA@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: rpcs3
Date: Sun, 26 Oct 2025 14:57:47 +0000
Message-ID: <455894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/455894
X-GitHub-Login: LucasFA
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

Build the rpcs3 package, no special configuration needed.

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/310354792

### Relevant log output
```console
error: Cannot build '/nix/store/kzhzp8l88hbc6wrjy9bxggavi1jwjy4g-rpcs3-0.0.38.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/pk8qb6lppb0cqrl2hhgkxjbs1q174mzd-rpcs3-0.0.38
       Last 25 log lines:
       >   505 |                 result.m_head = reverse();
       >       |                                 ^~~~~~~
       > /build/source/rpcs3/rpcs3qt/game_list_frame.cpp:139:18:   required from here
       >   139 |                 m_games.pop_all();
       >       |                 ~~~~~~~~~~~~~~~^~
       > /build/source/rpcs3/Emu/../util/atomic.hpp:1014:90: warning: dereferencing type-punned pointer might break strict-aliasing rules [-Wstrict-aliasing]
       >  1014 |                 return std::bit_cast<T>(__sync_lock_test_and_set(reinterpret_cast<u128*>(&dest), std::bit_cast<u128>(value)));
       >       |                                                                                          ^~~~~
       > In file included from /build/source/rpcs3/Emu/../stdafx.h:4,
       >                  from /build/source/rpcs3/rpcs3qt/gui_application.cpp:1:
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
       > make[1]: *** [CMakeFiles/Makefile2:1198: rpcs3/rpcs3qt/CMakeFiles/rpcs3_ui.dir/all] Error 2
       > make: *** [Makefile:136: all] Error 2
       For full logs, run:
         nix log /nix/store/kzhzp8l88hbc6wrjy9bxggavi1jwjy4g-rpcs3-0.0.38.drv
error: Cannot build '/nix/store/6wjzy5f3p0bcvccm3ximfxjdjpak915x-man-paths.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/s261dll1gnrnk70a9dvpffmc8qk7bk7z-man-paths
error: Cannot build '/nix/store/5d359f87qv4i4mxb18dhf8vdv2pdd438-rpcs3-0.0.38_fish-completions.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/6gk0n9qj6gz5qljcjnfpjzabdmq6f6mr-rpcs3-0.0.38_fish-completions
error: Cannot build '/nix/store/fv68kc5g4hl16qgx39nw8j7blpvrp65f-system-path.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/wz1a5hnk535fndv6m5c0z2mxkzw95p2z-system-path
error: Cannot build '/nix/store/66r07j80gbfh6aixgdabrmj1bnwjbrx3-nixos-system-<hostname>-25.11.20251025.6a08e6b.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/wp87lk7prj09qn6hjma4y2vgq2pg9qmf-nixos-system-<hostname>-25.11.20251025.6a08e6b
Command 'nix --extra-experimental-features 'nix-command flakes' build --print-out-paths '.#nixosConfigurations."<hostname>".config.system.build.toplevel'' returned non-zero exit status 1.
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.53, NixOS, 25.11 (Xantusia), 25.11.20251025.6a08e6b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/jd3y5kfy3ywv9lc229nz8vxqbrcyv93d-source`

### Notify maintainers

@ilian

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
GitHub: https://github.com/NixOS/nixpkgs/issues/455894
