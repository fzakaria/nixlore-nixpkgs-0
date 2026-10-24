From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] llvmPackages.compiler-rt: fix darwin ASan startup
Date: Sat, 24 Oct 2026 13:28:35 +0000
Message-ID: <578326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578326
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes this wedge in ASan initialization on recent (26.4+) macOS versions:
```
851 __asan::AsanInitFromRtl()  (in libclang_rt.asan_osx_dynamic.dylib) + 68  [0x104dcfda8]
  851 __asan::AsanInitInternal()  (in libclang_rt.asan_osx_dynamic.dylib) + 284  [0x104dcfeec]
    851 __asan::InitializeShadowMemory()  (in libclang_rt.asan_osx_dynamic.dylib) + 100  [0x104dd0ea4]
      851 __sanitizer::MemoryRangeIsAvailable(unsigned long, unsigned long)  (in libclang_rt.asan_osx_dynamic.dylib) + 164  [0x104de52ec]
        851 __sanitizer::MemoryMappingLayout::Next(__sanitizer::MemoryMappedSegment*)  (in libclang_rt.asan_osx_dynamic.dylib) + 128  [0x104de6d00]
          851 __sanitizer::get_dyld_hdr()  (in libclang_rt.asan_osx_dynamic.dylib) + 208  [0x104de6924]
            851 dyld_shared_cache_iterate_text_swift  (in Dyld) + 28  [0x2477778c8]
              851 _Block_copy  (in libsystem_blocks.dylib) + 84  [0x186b93d94]
                851 _malloc_type_malloc_outlined  (in libsystem_malloc.dylib) + 96  [0x186cda678]
                  851 _malloc_zone_malloc_instrumented_or_legacy  (in libsystem_malloc.dylib) + 152  [0x186cf6178]
                    851 __sanitizer_mz_malloc  (in libclang_rt.asan_osx_dynamic.dylib) + 32  [0x104dc3c44]
                      851 __asan::AsanInitFromRtl()  (in libclang_rt.asan_osx_dynamic.dylib) + 104  [0x104dcfdcc]
                        850 __sanitizer::StaticSpinMutex::LockSlow()  (in libclang_rt.asan_osx_dynamic.dylib) + 60  [0x104de440c]
                        + 838 __sanitizer::internal_sched_yield()  (in libclang_rt.asan_osx_dynamic.dylib) + 12  [0x104de12f0]
                        + ! 836 cthread_yield  (in libsystem_pthread.dylib) + 36  [0x186ec6c28]
                        + ! : 836 swtch_pri  (in libsystem_kernel.dylib) + 8,4  [0x186e85c88,0x186e85c84]
                        + ! 1 DYLD-STUB$$sched_yield  (in libclang_rt.asan_osx_dynamic.dylib) + 0  [0x104e0ba34]
                        + ! 1 cthread_yield  (in libsystem_pthread.dylib) + 16  [0x186ec6c14]
                        + 12 __sanitizer::internal_sched_yield()  (in libclang_rt.asan_osx_dynamic.dylib) + 12  [0x104de12f0]
                        1 __sanitizer::StaticSpinMutex::LockSlow()  (in libclang_rt.asan_osx_dynamic.dylib) + 60  [0x104de440c]
```
Checklist:
- [x] `tests.cc-wrapper.llvmTests.llvmPackages_21`
- [ ] `tests.cc-wrapper.llvmTests.llvmPackages_18`
- [ ] `swift`

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/578326
base-commit: c14830b563b03b56cd5c9ca828739e6a12a664c5
