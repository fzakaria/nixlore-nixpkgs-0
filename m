From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] djv: 2.0.8-unstable-2021-07-31 -> 3.1.1
Date: Fri, 31 Oct 2025 09:03:57 +0000
Message-ID: <455551.c3471998525@nixpkgs.nixlore.dev>
In-Reply-To: <455551@nixpkgs.nixlore.dev>
References: <455551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455551#issuecomment-3471998525
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 455551`
Commit: `4a9128ca699bf2b122874f34941852dc646095f3`

---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- djv
- feather-tk
- nativefiledialog-extended
- nativefiledialog-extended.dev
- tlrender

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- djv
- feather-tk
- nativefiledialog-extended
- nativefiledialog-extended.dev
- tlrender

---
### `x86_64-darwin`

  :x: 3 packages failed to build:

- djv
- feather-tk
- tlrender

  :white_check_mark: 2 packages built:

- nativefiledialog-extended
- nativefiledialog-extended.dev

---
### `aarch64-darwin`

  :x: 3 packages failed to build:

- djv
- feather-tk
- tlrender

  :white_check_mark: 2 packages built:

- nativefiledialog-extended
- nativefiledialog-extended.dev

---

Error logs: `x86_64-darwin`

feather-tk
<pre>      | ^
/nix/var/nix/builds/nix-24025-183988086/source/lib/feather-tk/core/FileUnix.cpp:38:9: warning: &#x27;FSRefMakePath&#x27; is deprecated: first deprecated in macOS 10.8 [-Wdeprecated-declarations]
   38 |         FSRefMakePath(&amp;ref, (UInt8*)&amp;path, PATH_MAX);
      |         ^
/nix/store/4mn3pvf8ahm21qjdh4r2w1lf90gcv9yq-apple-sdk-11.3/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/CarbonCore.framework/Headers/Files.h:4086:18: note: &#x27;FSRefMakePath&#x27; has been explicitly marked deprecated here
 4086 | extern OSStatus  FSRefMakePath(const FSRef *ref, UInt8 *path, UInt32 pathBufferSize)     __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_0, __MAC_10_8, __IPHONE_NA, __IPHONE_NA);
      |                  ^
2 warnings generated.
[ 60%] Building CXX object lib/feather-tk/core/CMakeFiles/feather-tk-core.dir/TimeUnix.cpp.o
[ 60%] Linking CXX shared library libfeather-tk-core.dylib
Undefined symbols for architecture x86_64:
  &quot;_FSFindFolder&quot;, referenced from:
      feather_tk::getUserPath(feather_tk::UserPath) in FileUnix.cpp.o
  &quot;_FSRefMakePath&quot;, referenced from:
      feather_tk::getUserPath(feather_tk::UserPath) in FileUnix.cpp.o
ld: symbol(s) not found for architecture x86_64
clang++: error: linker command failed with exit code 1 (use -v to see invocation)
make[2]: *** [lib/feather-tk/core/CMakeFiles/feather-tk-core.dir/build.make:728: lib/feather-tk/core/libfeather-tk-core.dylib] Error 1
make[1]: *** [CMakeFiles/Makefile2:304: lib/feather-tk/core/CMakeFiles/feather-tk-core.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

---

Error logs: `aarch64-darwin`

feather-tk
<pre>      | ^
/nix/var/nix/builds/nix-22086-816052136/source/lib/feather-tk/core/FileUnix.cpp:38:9: warning: &#x27;FSRefMakePath&#x27; is deprecated: first deprecated in macOS 10.8 [-Wdeprecated-declarations]
   38 |         FSRefMakePath(&amp;ref, (UInt8*)&amp;path, PATH_MAX);
      |         ^
/nix/store/ybygcq3s191f07bwgxbqpgqv0ak4h17k-apple-sdk-11.3/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/CarbonCore.framework/Headers/Files.h:4086:18: note: &#x27;FSRefMakePath&#x27; has been explicitly marked deprecated here
 4086 | extern OSStatus  FSRefMakePath(const FSRef *ref, UInt8 *path, UInt32 pathBufferSize)     __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_0, __MAC_10_8, __IPHONE_NA, __IPHONE_NA);
      |                  ^
2 warnings generated.
[ 60%] Building CXX object lib/feather-tk/core/CMakeFiles/feather-tk-core.dir/TimeUnix.cpp.o
[ 60%] Linking CXX shared library libfeather-tk-core.dylib
Undefined symbols for architecture arm64:
  &quot;_FSFindFolder&quot;, referenced from:
      feather_tk::getUserPath(feather_tk::UserPath) in FileUnix.cpp.o
  &quot;_FSRefMakePath&quot;, referenced from:
      feather_tk::getUserPath(feather_tk::UserPath) in FileUnix.cpp.o
ld: symbol(s) not found for architecture arm64
clang++: error: linker command failed with exit code 1 (use -v to see invocation)
make[2]: *** [lib/feather-tk/core/CMakeFiles/feather-tk-core.dir/build.make:728: lib/feather-tk/core/libfeather-tk-core.dylib] Error 1
make[1]: *** [CMakeFiles/Makefile2:304: lib/feather-tk/core/CMakeFiles/feather-tk-core.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>
