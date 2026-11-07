From: "Chaddai" <Chaddai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: keepassxc
Date: Sat, 07 Nov 2026 21:21:07 +0000
Message-ID: <584700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/584700
X-GitHub-Login: Chaddai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

Build under macOS (aarch64-darwin). 

Everything seems to build fine, tests pass, but documentation seems to be missing so the install phase fail with:

mv: cannot stat '/nix/store/z7j9j2mzyw0fhr8k97jz0lvvvyixq8dj-keepassxc-2.8.0/share/keepassxc/docs/': No such file or directory

### Can Hydra reproduce this build failure?

Hydra is currently rebuilding this package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
structuredAttrs is enabled
Running phase: qtPreHook
@nix { "action": "setPhase", "phase": "qtPreHook" }
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/vrg4h98sggj563rywijllwc97vvbq2hp-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/2lx7ddwfxxm1gbhb08fg49ji2pyq566v-darwin-remove-macdeployqt.patch
patching file CMakeLists.txt
Hunk #2 succeeded at 487 with fuzz 2 (offset 13 lines).
patching file src/post_install/CMakeLists.txt
Hunk #1 succeeded at 1 with fuzz 2.
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DCMAKE_INSTALL_LOCALEDIR=/nix/store/z7j9j2mzyw0fhr8k97jz0lvvvyixq8dj-keepassxc-2.8.0/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/z7j9j2mzyw0fhr8k97jz0lvvvyixq8dj-keepassxc-2.8.0/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/z7j9j2mzyw0fhr8k97jz0lvvvyixq8dj-keepassxc-2.8.0/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/hqymgyqhzj63sacp1wfxqkrlz4mwif9v-keepassxc-2.8.0-doc/share/doc/KeePassXC -DCMAKE_INSTALL_INFODIR=/nix/store/z7j9j2mzyw0fhr8k97jz0lvvvyixq8dj-keepassxc-2.8.0/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/h5g1xlqj494bi894a5b1r7nkl68rhqjg-keepassxc-2.8.0-man/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/z7j9j2mzyw0fhr8k97jz0lvvvyixq8dj-keepassxc-2.8.0/include -DCMAKE_INSTALL_SBINDIR=/nix/store/z7j9j2mzyw0fhr8k97jz0lvvvyixq8dj-keepassxc-2.8.0/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/z7j9j2mzyw0fhr8k97jz0lvvvyixq8dj-keepassxc-2.8.0/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/z7j9j2mzyw0fhr8k97jz0lvvvyixq8dj-keepassxc-2.8.0/lib -DCMAKE_STRIP=/nix/store/8z7gv889g2cxbvmwcibdzvmikllc51qv-clang-wrapper-21.1.8/bin/strip -DCMAKE_RANLIB=/nix/store/8z7gv889g2cxbvmwcibdzvmikllc51qv-clang-wrapper-21.1.8/bin/ranlib -DCMAKE_AR=/nix/store/8z7gv889g2cxbvmwcibdzvmikllc51qv-clang-wrapper-21.1.8/bin/ar -DCMAKE_C_COMPILER=clang -DCMAKE_CXX_COMPILER=clang++ -DCMAKE_INSTALL_PREFIX=/nix/store/z7j9j2mzyw0fhr8k97jz0lvvvyixq8dj-keepassxc-2.8.0 -DKEEPASSXC_BUILD_TYPE:STRING=Release -DWITH_GUI_TESTS:BOOL=TRUE -DKPXC_FEATURE_UPDATES:BOOL=FALSE -DWITH_X11:BOOL=TRUE -DKPXC_MINIMAL:BOOL=FALSE -DKPXC_FEATURE_DOCS:BOOL=TRUE -DKPXC_FEATURE_BROWSER:BOOL=TRUE -DKPXC_FEATURE_NETWORK:BOOL=TRUE -DKPXC_FEATURE_SSHAGENT:BOOL=TRUE -DKPXC_FEATURE_FDOSECRETS:BOOL=FALSE -DQT_OPTIONAL_TOOLS_PATH=/nix/store/33rair0k7ncn5rm8qy4kpy4vpx1n7czs-qttools-6.12.0 -DQT_OPTIONAL_TOOLS_PATH=/nix/store/33rair0k7ncn5rm8qy4kpy4vpx1n7czs-qttools-6.12.0 -DQT_OPTIONAL_TOOLS_PATH=/nix/store/33rair0k7ncn5rm8qy4kpy4vpx1n7czs-qttools-6.12.0
-- The C compiler identification is Clang 21.1.8
-- The CXX compiler identification is Clang 21.1.8
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/8z7gv889g2cxbvmwcibdzvmikllc51qv-clang-wrapper-21.1.8/bin/clang - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/8z7gv889g2cxbvmwcibdzvmikllc51qv-clang-wrapper-21.1.8/bin/clang++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Found Git HEAD Revision:

-- Setting up build for KeePassXC v2.8.0

-- Biometry compiler support: TRUE
-- Touch ID compiler support: TRUE
-- Apple watch compiler support: TRUE
-- Performing Test HAVE_PR_SET_DUMPABLE
-- Performing Test HAVE_PR_SET_DUMPABLE - Failed
-- Performing Test HAVE_MALLOC_H
-- Performing Test HAVE_MALLOC_H - Failed
-- Performing Test HAVE_MALLOC_USABLE_SIZE
-- Performing Test HAVE_MALLOC_USABLE_SIZE - Failed
-- Performing Test HAVE_RLIMIT_CORE
-- Performing Test HAVE_RLIMIT_CORE - Success
-- Could NOT find OpenMP_C (missing: OpenMP_C_FLAGS OpenMP_C_LIB_NAMES)
-- Could NOT find OpenMP_CXX (missing: OpenMP_CXX_FLAGS OpenMP_CXX_LIB_NAMES)
-- Could NOT find OpenMP (missing: OpenMP_C_FOUND OpenMP_CXX_FOUND)
-- Performing Test CXX_HASSFINAE_INCOMPLETE_FLAG
-- Performing Test CXX_HASSFINAE_INCOMPLETE_FLAG - Failed
-- Performing Test CC_HAS_Werror_format_security
-- Performing Test CC_HAS_Werror_format_security - Success
-- Performing Test CXX_HAS_Werror_format_security
-- Performing Test CXX_HAS_Werror_format_security - Success
-- Performing Test CC_HAS_Werror_implicit_function_declaration
-- Performing Test CC_HAS_Werror_implicit_function_declaration - Success
-- Performing Test CC_HAS_Wcast_align
-- Performing Test CC_HAS_Wcast_align - Success
-- Performing Test CXX_HAS_Wcast_align
-- Performing Test CXX_HAS_Wcast_align - Success
-- Performing Test CXX_HAS_fsized_deallocation
-- Performing Test CXX_HAS_fsized_deallocation - Success
-- Performing Test HAVE_DEALLOCATION_FUNCTIONS
-- Performing Test HAVE_DEALLOCATION_FUNCTIONS - Success
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD - Success
-- Found Threads: TRUE
-- Performing Test HAVE_STDATOMIC
-- Performing Test HAVE_STDATOMIC - Success
-- Found WrapAtomic: TRUE
-- Found OpenGL: /nix/store/kjwjbh7p69zsqvqygv43jy4fbwicplg8-apple-sdk-15.5/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/OpenGL.framework
-- Found WrapOpenGL: TRUE
-- Found WrapVulkanHeaders: /nix/store/81lbnpaijmi3is7kln20dxalwkypanxs-vulkan-headers-1.4.363.0/include
-- Found Botan: /nix/store/f6idk02mzax7k1iraj4vk0w99baxcgxr-botan-3.13.0/lib/libbotan-3.dylib (found version "3.13.0")
-- Found ZLIB: /nix/store/arspcb0pa15f9f2b079k1kpqik297fxz-zlib-1.3.2/lib/libz.dylib (found version "1.3.2")
-- Found Minizip: /nix/store/b61v5pgfiy8f302v186n42bnqaid8afz-minizip-1.3.2/lib/libminizip.dylib
-- Checking for module 'libpcsclite'
--   Found libpcsclite, version 2.4.1
-- Found PCSC: pcsclite
-- Using internal built zxcvbn library
-- Found PkgConfig: /nix/store/8rqbivyzdx8xkj8k47b07f4089bz32pb-pkg-config-wrapper-0.29.2/bin/pkg-config (found version "0.29.2")
-- Checking for module 'readline'
--   Found readline, version 8.3
-- Found QREncode: /nix/store/9gvld83zpx9klqy0wzfhg1jkn7awxwxf-qrencode-4.1.1/lib/libqrencode.dylib
-- Including translations...

-- Using asciidoctor: /nix/store/3yrdycjk3jq5c767d2arykfvwhmclbcr-asciidoctor-2.0.26/bin/asciidoctor
--
-- Enabled features:
 * Browser, Browser integration and passkeys support
 * SSH Agent, SSH Agent integration
 * Networking, Code that can reach out to external networks is included (e.g. downloading icons)
 * Documentation, Offline documentation

-- Disabled features:
 * Update Checks, Periodic update checks can be performed

-- Configuring done (12.2s)
-- Generating done (2.0s)
CMake Warning (unused-cli):
  Manually-specified variables were not used by the project:

    CMAKE_EXPORT_NO_PACKAGE_REGISTRY


-- Build files have been written to: /private/tmp/nix-build-keepassxc-2.8.0.drv-0/source/build
cmake: enabled parallel building
cmake: enabled parallel installing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: -j10 SHELL=/nix/store/i1pdjlwb27ki88zssg5q2h696v1r1m15-bash-5.3p20/bin/bash
[  0%] Built target zxcvbn_autogen_timestamp_deps
[  0%] Built target qrcode_autogen_timestamp_deps
[  0%] Built target browser_autogen_timestamp_deps
[  0%] Built target sshagent_autogen_timestamp_deps
[  0%] Built target text_stream_autogen_timestamp_deps
[  0%] Built target autotype_autogen_timestamp_deps
[  0%] Generating keepassxc_ar.qm

...

buildPhase completed in 3 minutes 1 seconds
Running phase: checkPhase
@nix { "action": "setPhase", "phase": "checkPhase" }
Running tests...
Test project /private/tmp/nix-build-keepassxc-2.8.0.drv-0/source/build
      Start  1: test_windows_deployqt_host_triplet_set
      Start  2: test_windows_deployqt_host_triplet_arm64

...

100% tests passed out of 42

Total Test time (real) =  11.95 sec
Running phase: glibPreInstallPhase
@nix { "action": "setPhase", "phase": "glibPreInstallPhase" }
Running phase: glibPreInstallPhase
@nix { "action": "setPhase", "phase": "glibPreInstallPhase" }
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
install flags: -j10 SHELL=/nix/store/i1pdjlwb27ki88zssg5q2h696v1r1m15-bash-5.3p20/bin/bash gsettingsschemadir=/nix/store/z7j9j2mzyw0fhr8k97jz0lvvvyixq8dj-keepassxc-2.8.0/share/gsettings-schemas/keepassxc-2.8.0/glib-2.0/schemas/ gsettingsschemadir=/nix/store/z7j9j2mzyw0fhr8k97jz0lvvvyixq8dj-keepassxc-2.8.0/share/gsettings-schemas/keepassxc-2.8.0/glib-2.0/schemas/ install
[  0%] Built target proxy_alloc_autogen_timestamp_deps

...

[100%] Built target testguiattachments
Install the project...
-- Install configuration: "Release"
-- Installing: /nix/store/z7j9j2mzyw0fhr8k97jz0lvvvyixq8dj-keepassxc-2.8.0/Applications/KeePassXC.app/Contents/MacOS/keepassxc-proxy
-- Installing: /nix/store/z7j9j2mzyw0fhr8k97jz0lvvvyixq8dj-keepassxc-2.8.0/Applications/KeePassXC.app/Contents/MacOS/keepassxc-cli

...

-- Installing: /nix/store/z7j9j2mzyw0fhr8k97jz0lvvvyixq8dj-keepassxc-2.8.0/Applications/KeePassXC.app/Contents/Resources/man/man1/keepassxc-cli.1
mv: cannot stat '/nix/store/z7j9j2mzyw0fhr8k97jz0lvvvyixq8dj-keepassxc-2.8.0/share/keepassxc/docs/': No such file or directory
```

### Additional context

_No response_

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 27.2.0, macOS 27.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Lix, like Nix) 2.93.0
System type: aarch64-darwin
Additional system types:
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /Users/chaddai/.config/nix/nix.conf:/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/0vn9444lszwlxrg98krrpyfdl4hgdzy6-lix-2.93.0/share`
 - nixpkgs: `/nix/store/22wgynxys0wkin1s3g38y9fghidikm0w-source`

### Notify maintainers

@SigmaSquadron @ryand56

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
GitHub: https://github.com/NixOS/nixpkgs/issues/584700
