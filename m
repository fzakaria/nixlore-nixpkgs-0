From: "devurandom" <devurandom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: kdePackages.libquotient
Date: Fri, 24 Oct 2025 07:35:06 +0000
Message-ID: <455152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/455152
X-GitHub-Login: devurandom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

`environment.systemPackages = [ pkgs.kdePackages.itinerary ]`, which depends on `libquotient`.

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/310403207

### Relevant log output
```console
Running phase: qtPreHook
@nix { "action": "setPhase", "phase": "qtPreHook" }
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/fpm4kp425rka5hy8vqaya4ybfwxkbv9i-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
substituteStream() in derivation libquotient-0.9.1: WARNING: '--replace' is deprecated, use --replace-{fail,warn,quiet}. (file 'Quotient.pc.in')
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/zdqs6x1310c3sk15ayagyjlyd667x70i-libquotient-0.9.1/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/zdqs6x1310c3sk15ayagyjlyd667x70i-libquotient-0.9.1/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/zdqs6x1310c3sk15ayagyjlyd667x70i-libquotient-0.9.1/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/zdqs6x1310c3sk15ayagyjlyd667x70i-libquotient-0.9.1/share/doc/Quotient -DCMAKE_INSTALL_INFODIR=/nix/store/zdqs6x1310c3sk15ayagyjlyd667x70i-libquotient-0.9.1/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/zdqs6x1310c3sk15ayagyjlyd667x70i-libquotient-0.9.1/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/kvqay5cm9xfiv8nbnbx2kjhyxsi2b7si-libquotient-0.9.1-dev/include -DCMAKE_INSTALL_SBINDIR=/nix/store/zdqs6x1310c3sk15ayagyjlyd667x70i-libquotient-0.9.1/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/zdqs6x1310c3sk15ayagyjlyd667x70i-libquotient-0.9.1/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/zdqs6x1310c3sk15ayagyjlyd667x70i-libquotient-0.9.1/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/x8mydcgbry214s802nzvy7fdljx404ym-gcc-wrapper-14.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/x8mydcgbry214s802nzvy7fdljx404ym-gcc-wrapper-14.3.0/bin/ranlib -DCMAKE_AR=/nix/store/x8mydcgbry214s802nzvy7fdljx404ym-gcc-wrapper-14.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/zdqs6x1310c3sk15ayagyjlyd667x70i-libquotient-0.9.1 -DQuotient_ENABLE_E2EE=ON
-- The CXX compiler identification is GNU 14.3.0
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/x8mydcgbry214s802nzvy7fdljx404ym-gcc-wrapper-14.3.0/bin/g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- 
-- Configuring Quotient 0.9.1 ==>
-- Performing Test Wall_SUPPORTED
-- Performing Test Wall_SUPPORTED - Success
-- Performing Test Wpedantic_SUPPORTED
-- Performing Test Wpedantic_SUPPORTED - Success
-- Performing Test Wextra_SUPPORTED
-- Performing Test Wextra_SUPPORTED - Success
-- Performing Test Werror=return-type_SUPPORTED
-- Performing Test Werror=return-type_SUPPORTED - Success
-- Performing Test Wno-unused-parameter_SUPPORTED
-- Performing Test Wno-unused-parameter_SUPPORTED - Success
-- Performing Test Wno-gnu-zero-variadic-macro-arguments_SUPPORTED
-- Performing Test Wno-gnu-zero-variadic-macro-arguments_SUPPORTED - Failed
-- Performing Test Wno-subobject-linkage_SUPPORTED
-- Performing Test Wno-subobject-linkage_SUPPORTED - Success
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD - Success
-- Found Threads: TRUE
-- Performing Test HAVE_STDATOMIC
-- Performing Test HAVE_STDATOMIC - Success
-- Found WrapAtomic: TRUE
-- Found OpenGL: /nix/store/as2rg79vk4z7frb7hy27nmadc3fp1a4j-libglvnd-1.7.0/lib/libOpenGL.so
-- Found WrapOpenGL: TRUE
-- Found WrapVulkanHeaders: /nix/store/icyb0ffm7i4sajzphnf818firkqlx71h-vulkan-headers-1.4.328.0/include
-- Found OpenSSL: /nix/store/llswcygvgv9x2sa3z6j7i0g5iqqmn5gn-openssl-3.6.0/lib/libcrypto.so (found suitable version "3.6.0", minimum required is "1.1.0")
-- 
-- == libQuotient 0.9.1 configuration summary ==
-- 
-- Build type: Release
-- Using compiler: GNU 14.3.0
-- Install prefix: /nix/store/zdqs6x1310c3sk15ayagyjlyd667x70i-libquotient-0.9.1
--   Header files install prefix: /nix/store/zdqs6x1310c3sk15ayagyjlyd667x70i-libquotient-0.9.1//nix/store/kvqay5cm9xfiv8nbnbx2kjhyxsi2b7si-libquotient-0.9.1-dev/include
-- Using Qt 6.10.0 at /nix/store
-- Using QtKeychain 0.15.0 at /nix/store/ya6bi510ykvkmciac53frcxiypdwsryn-qtkeychain-0.15.0/lib/cmake/Qt6Keychain
-- Using libOlm 3.2.16 at /nix/store/pc0giyxhqizsfpcmiykkdw37s2k08sil-olm-3.2.16/lib/cmake/Olm
-- Using OpenSSL libcrypto 3.6.0 at /nix/store/llswcygvgv9x2sa3z6j7i0g5iqqmn5gn-openssl-3.6.0/lib/libcrypto.so
-- 
-- The following features have been disabled:

 * EnableApiCodeGeneration, build target update-api

-- <== End of libQuotient configuration
-- Configuring done (6.4s)
[31mCMake Error at CMakeLists.txt:365 (target_link_libraries):
  Target "QuotientQt6" links to:

    Qt6::CorePrivate

  but the target was not found.  Possible reasons include:

    * There is a typo in the target name.
    * A find_package call is missing for an IMPORTED target.
    * An ALIAS target is missing.


[0m
-- Generating done (0.1s)
[33mCMake Warning:
  Manually-specified variables were not used by the project:

    CMAKE_C_COMPILER
    CMAKE_EXPORT_NO_PACKAGE_REGISTRY
    CMAKE_POLICY_DEFAULT_CMP0025
    Quotient_ENABLE_E2EE

[0m
[0mCMake Generate step failed.  Build files cannot be regenerated correctly.[0m
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.3, NixOS, 25.11 (Xantusia), 25.11.20251019.5e2a59a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/7agp54mgffm9m1wc1kgmkm37pvy18qhf-source`

### Notify maintainers

@matthiasbeyer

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
GitHub: https://github.com/NixOS/nixpkgs/issues/455152
