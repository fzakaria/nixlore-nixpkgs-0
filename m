From: "BirdeeHub" <BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: mpv
Date: Sun, 01 Feb 2026 09:25:48 +0000
Message-ID: <485876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/485876
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

It fails on mac but not linux. It tries to build swift from source.

I don't have a mac.

Here is the PR with the tests https://github.com/BirdeeHub/nix-wrapper-modules/pull/262

Direct raw log link (it was an hour 30m run because its rebuilding swift, scroll way to the end)

https://productionresultssa2.blob.core.windows.net/actions-results/98f3fb6a-c53a-464b-a6b4-9743ffaa8907/workflow-job-run-8ae84928-34d9-5117-b5c1-fa66d83db526/logs/job/job-logs.txt?rsct=text%2Fplain&se=2026-02-01T09%3A32%3A20Z&sig=LKluFSqOJPKPIxU8in%2B3M73HEowIfi1pns4rz1bW%2Bfg%3D&ske=2026-02-01T10%3A37%3A11Z&skoid=ca7593d4-ee42-46cd-af88-8b886a2f84eb&sks=b&skt=2026-02-01T06%3A37%3A11Z&sktid=398a6654-997b-47e9-b12b-9515b896b4de&skv=2025-11-05&sp=r&spr=https&sr=b&st=2026-02-01T09%3A22%3A15Z&sv=2025-11-05

### Can Hydra reproduce this build failure?

Hydra is currently rebuilding this package.

### Link to Hydra build job

I searched mpv, it says ? for it.

### Relevant log output
```console
2026-02-01T08:35:36.3302080Z     [1138/1373] Linking CXX static library lib/libimportedHeaderDependencies.a
2026-02-01T08:35:36.3302390Z     [1139/1373] Building CXX object tools/swift-demangle-yamldump/CMakeFiles/swift-demangle-yamldump.dir/swift-demangle-yamldump.cpp.o
2026-02-01T08:35:36.3303210Z     Warning: supplying the --target arm64-apple-macosx14.0 != arm64-apple-darwin argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
2026-02-01T08:35:36.3303300Z     [1140/1373] Building swift module Basic
2026-02-01T08:35:36.3303670Z     FAILED: bootstrapping1/SwiftCompilerSources/Basic.o /nix/var/nix/builds/nix-18996-1432055527/build/swift/bootstrapping1/SwiftCompilerSources/Basic.o 
2026-02-01T08:35:36.3325510Z     cd /nix/var/nix/builds/nix-18996-1432055527/src/swift/SwiftCompilerSources && /nix/var/nix/builds/nix-18996-1432055527/build/swift/bootstrapping0/bin/swiftc -c -o /nix/var/nix/builds/nix-18996-1432055527/build/swift/bootstrapping1/SwiftCompilerSources/Basic.o -sdk /nix/store/8pk2m0fn7z5dlb86z5qlv1pxa8w68idx-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX14.4.sdk -I /nix/var/nix/builds/nix-18996-1432055527/build/swift/bootstrapping0/bin/../lib -I /nix/store/8pk2m0fn7z5dlb86z5qlv1pxa8w68idx-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX14.4.sdk/usr/lib -target arm64-apple-macosx14.0 -module-name Basic -emit-module -emit-module-path /nix/var/nix/builds/nix-18996-1432055527/build/swift/bootstrapping1/SwiftCompilerSources/Basic.swiftmodule -parse-as-library /nix/var/nix/builds/nix-18996-1432055527/src/swift/SwiftCompilerSources/Sources/Basic/SourceLoc.swift /nix/var/nix/builds/nix-18996-1432055527/src/swift/SwiftCompilerSources/Sources/Basic/Utils.swift -wmo -Xfrontend -validate-tbd-against-ir=none -Xfrontend -enable-experimental-cxx-interop -Xcc -std=c++17 -Xcc -UIBOutlet -Xcc -UIBAction -Xcc -UIBInspectable -Xfrontend -disable-implicit-string-processing-module-import -O -cross-module-optimization -Xcc -DNDEBUG -Xcc -I -Xcc /nix/var/nix/builds/nix-18996-1432055527/src/llvm-project/llvm/include -Xcc -I -Xcc /nix/var/nix/builds/nix-18996-1432055527/build/llvm/include -Xcc -I -Xcc /nix/var/nix/builds/nix-18996-1432055527/src/llvm-project/clang/include -Xcc -I -Xcc /nix/var/nix/builds/nix-18996-1432055527/build/llvm/tools/clang/include -Xcc -I -Xcc /nix/var/nix/builds/nix-18996-1432055527/src/swift/include -Xcc -I -Xcc /nix/var/nix/builds/nix-18996-1432055527/build/swift/SwiftCompilerSources/../include -I /nix/var/nix/builds/nix-18996-1432055527/build/swift/bootstrapping1/SwiftCompilerSources
2026-02-01T08:35:36.3326470Z     Warning: supplying the --target arm64-apple-macosx14.0 != arm64-apple-darwin argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
2026-02-01T08:35:36.3326810Z     <unknown>:0: warning: the '-enable-experimental-cxx-interop' flag is deprecated; please pass '-cxx-interoperability-mode=' instead
2026-02-01T08:35:36.3327270Z     <unknown>:0: note: Swift will maintain source compatibility for imported APIs based on the selected compatibility mode, so updating the Swift compiler will not change how APIs are imported
2026-02-01T08:35:36.3327540Z     Please submit a bug report (https://swift.org/contributing/#reporting-bugs) and include the crash backtrace.
2026-02-01T08:35:36.3327580Z     Stack dump:
2026-02-01T08:35:36.3356310Z     0.	Program arguments: /nix/var/nix/builds/nix-18996-1432055527/build/swift/bootstrapping0/bin/swift-frontend-unwrapped -frontend -c /nix/var/nix/builds/nix-18996-1432055527/src/swift/SwiftCompilerSources/Sources/Basic/SourceLoc.swift /nix/var/nix/builds/nix-18996-1432055527/src/swift/SwiftCompilerSources/Sources/Basic/Utils.swift -emit-module-path /nix/var/nix/builds/nix-18996-1432055527/build/swift/bootstrapping1/SwiftCompilerSources/Basic.swiftmodule -emit-module-doc-path /nix/var/nix/builds/nix-18996-1432055527/build/swift/bootstrapping1/SwiftCompilerSources/Basic.swiftdoc -emit-module-source-info-path /nix/var/nix/builds/nix-18996-1432055527/build/swift/bootstrapping1/SwiftCompilerSources/Basic.swiftsourceinfo -target arm64-apple-macosx14.0 -Xllvm -aarch64-use-tbi -enable-objc-interop -sdk /nix/store/8pk2m0fn7z5dlb86z5qlv1pxa8w68idx-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX14.4.sdk -I /nix/var/nix/builds/nix-18996-1432055527/build/swift/bootstrapping0/bin/../lib -I /nix/store/8pk2m0fn7z5dlb86z5qlv1pxa8w68idx-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX14.4.sdk/usr/lib -I /nix/var/nix/builds/nix-18996-1432055527/build/swift/bootstrapping1/SwiftCompilerSources -I /nix/store/ilmqr9k0qfyh5icd8nzzmphrcyjaqn5p-apple-swift-core/lib/swift -I /nix/store/6mp7w55mz9frcya56aqzny2y7d6pi9ws-libSystem-B/include -I /nix/store/0s2nwdax6l24grm24x17idddy65y8x89-libxcrypt-4.5.2/include -I /nix/store/1kr9hamyz14ac9v64bg7wb6qkbsizygw-python3-3.12.12-env/include -I /nix/store/ba2k0xm0m7vwgi7f0625kbxckgrx2zfs-libcxx-20.1.0+apple-sdk-26.0/include -I /nix/store/47d3ak31qp8qavc3w6np7p48ccylwqwd-compiler-rt-libc-21.1.8-dev/include -I /nix/store/ab43gk9xl2ssnz3yzs484csd5axv1kqk-libxml2-2.15.1-dev/include -I /nix/store/yamly6ym3hyi0589isqyb5w0y4n2fdbg-libiconv-109.100.2-dev/include -I /nix/store/nq7w9cx2jhqxi2ha92clba1fjgqns1xg-libresolv-91-dev/include -I /nix/store/3ifp90k41wpp3pmy8wgc6iafc86xy24w-libsbuf-14.1.0-dev/include -I /nix/store/0s2nwdax6l24grm24x17idddy65y8x89-libxcrypt-4.5.2/include -I /nix/store/1kr9hamyz14ac9v64bg7wb6qkbsizygw-python3-3.12.12-env/include -I /nix/store/ba2k0xm0m7vwgi7f0625kbxckgrx2zfs-libcxx-20.1.0+apple-sdk-26.0/include -I /nix/store/47d3ak31qp8qavc3w6np7p48ccylwqwd-compiler-rt-libc-21.1.8-dev/include -I /nix/store/ab43gk9xl2ssnz3yzs484csd5axv1kqk-libxml2-2.15.1-dev/include -I /nix/store/yamly6ym3hyi0589isqyb5w0y4n2fdbg-libiconv-109.100.2-dev/include -I /nix/store/nq7w9cx2jhqxi2ha92clba1fjgqns1xg-libresolv-91-dev/include -I /nix/store/3ifp90k41wpp3pmy8wgc6iafc86xy24w-libsbuf-14.1.0-dev/include -I /nix/var/nix/builds/nix-18996-1432055527/build/libcxx/include/c++/v1 -O -validate-tbd-against-ir=none -enable-experimental-cxx-interop -disable-implicit-string-processing-module-import -external-plugin-path /nix/store/8pk2m0fn7z5dlb86z5qlv1pxa8w68idx-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX14.4.sdk/usr/lib/swift/host/plugins#/nix/store/8pk2m0fn7z5dlb86z5qlv1pxa8w68idx-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX14.4.sdk/usr/bin/swift-plugin-server -external-plugin-path /nix/store/8pk2m0fn7z5dlb86z5qlv1pxa8w68idx-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX14.4.sdk/usr/local/lib/swift/host/plugins#/nix/store/8pk2m0fn7z5dlb86z5qlv1pxa8w68idx-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX14.4.sdk/usr/bin/swift-plugin-server -external-plugin-path /nix/store/8pk2m0fn7z5dlb86z5qlv1pxa8w68idx-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/usr/lib/swift/host/plugins#/nix/store/8pk2m0fn7z5dlb86z5qlv1pxa8w68idx-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/usr/bin/swift-plugin-server -external-plugin-path /nix/store/8pk2m0fn7z5dlb86z5qlv1pxa8w68idx-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/usr/local/lib/swift/host/plugins#/nix/store/8pk2m0fn7z5dlb86z5qlv1pxa8w68idx-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/usr/bin/swift-plugin-server -plugin-path /nix/var/nix/builds/nix-18996-1432055527/build/swift/bootstrapping0/lib/swift/host/plugins -plugin-path /nix/var/nix/builds/nix-18996-1432055527/build/swift/bootstrapping0/local/lib/swift/host/plugins -Xcc -mmacos-version-min=14.0 -Xcc -fno-omit-frame-pointer -Xcc -mno-omit-leaf-frame-pointer -Xcc -Werror=unguarded-availability -Xcc -std=c++17 -Xcc -UIBOutlet -Xcc -UIBAction -Xcc -UIBInspectable -Xcc -DNDEBUG -Xcc -I -Xcc /nix/var/nix/builds/nix-18996-1432055527/src/llvm-project/llvm/include -Xcc -I -Xcc /nix/var/nix/builds/nix-18996-1432055527/build/llvm/include -Xcc -I -Xcc /nix/var/nix/builds/nix-18996-1432055527/src/llvm-project/clang/include -Xcc -I -Xcc /nix/var/nix/builds/nix-18996-1432055527/build/llvm/tools/clang/include -Xcc -I -Xcc /nix/var/nix/builds/nix-18996-1432055527/src/swift/include -Xcc -I -Xcc /nix/var/nix/builds/nix-18996-1432055527/build/swift/SwiftCompilerSources/../include -Xcc -B/nix/store/6mp7w55mz9frcya56aqzny2y7d6pi9ws-libSystem-B/lib/ -Xcc -idirafter -Xcc /nix/store/6mp7w55mz9frcya56aqzny2y7d6pi9ws-libSystem-B/include -Xcc -fmacro-prefix-map=/nix/store/6mp7w55mz9frcya56aqzny2y7d6pi9ws-libSystem-B/include=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libSystem-B/include -Xcc -B/nix/store/3027pfic50ihg817fhvmgxffgy9p5z3i-clang-21.1.8-lib/lib -Xcc -frandom-seed=h8jlj4jnxb -Xcc -isystem -Xcc /nix/store/0s2nwdax6l24grm24x17idddy65y8x89-libxcrypt-4.5.2/include -Xcc -fmacro-prefix-map=/nix/store/0s2nwdax6l24grm24x17idddy65y8x89-libxcrypt-4.5.2=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libxcrypt-4.5.2 -Xcc -isystem -Xcc /nix/store/1kr9hamyz14ac9v64bg7wb6qkbsizygw-python3-3.12.12-env/include -Xcc -fmacro-prefix-map=/nix/store/1kr9hamyz14ac9v64bg7wb6qkbsizygw-python3-3.12.12-env=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-python3-3.12.12-env -Xcc -isystem -Xcc /nix/store/ba2k0xm0m7vwgi7f0625kbxckgrx2zfs-libcxx-20.1.0+apple-sdk-26.0/include -Xcc -fmacro-prefix-map=/nix/store/ba2k0xm0m7vwgi7f0625kbxckgrx2zfs-libcxx-20.1.0+apple-sdk-26.0=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libcxx-20.1.0+apple-sdk-26.0 -Xcc -isystem -Xcc /nix/store/47d3ak31qp8qavc3w6np7p48ccylwqwd-compiler-rt-libc-21.1.8-dev/include -Xcc -fmacro-prefix-map=/nix/store/47d3ak31qp8qavc3w6np7p48ccylwqwd-compiler-rt-libc-21.1.8-dev=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-compiler-rt-libc-21.1.8-dev -Xcc -isystem -Xcc /nix/store/ab43gk9xl2ssnz3yzs484csd5axv1kqk-libxml2-2.15.1-dev/include -Xcc -fmacro-prefix-map=/nix/store/ab43gk9xl2ssnz3yzs484csd5axv1kqk-libxml2-2.15.1-dev=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libxml2-2.15.1-dev -Xcc -isystem -Xcc /nix/store/yamly6ym3hyi0589isqyb5w0y4n2fdbg-libiconv-109.100.2-dev/include -Xcc -fmacro-prefix-map=/nix/store/yamly6ym3hyi0589isqyb5w0y4n2fdbg-libiconv-109.100.2-dev=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libiconv-109.100.2-dev -Xcc -isystem -Xcc /nix/store/nq7w9cx2jhqxi2ha92clba1fjgqns1xg-libresolv-91-dev/include -Xcc -fmacro-prefix-map=/nix/store/nq7w9cx2jhqxi2ha92clba1fjgqns1xg-libresolv-91-dev=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libresolv-91-dev -Xcc -isystem -Xcc /nix/store/3ifp90k41wpp3pmy8wgc6iafc86xy24w-libsbuf-14.1.0-dev/include -Xcc -fmacro-prefix-map=/nix/store/3ifp90k41wpp3pmy8wgc6iafc86xy24w-libsbuf-14.1.0-dev=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libsbuf-14.1.0-dev -Xcc -isystem -Xcc /nix/store/0s2nwdax6l24grm24x17idddy65y8x89-libxcrypt-4.5.2/include -Xcc -fmacro-prefix-map=/nix/store/0s2nwdax6l24grm24x17idddy65y8x89-libxcrypt-4.5.2=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libxcrypt-4.5.2 -Xcc -isystem -Xcc /nix/store/1kr9hamyz14ac9v64bg7wb6qkbsizygw-python3-3.12.12-env/include -Xcc -fmacro-prefix-map=/nix/store/1kr9hamyz14ac9v64bg7wb6qkbsizygw-python3-3.12.12-env=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-python3-3.12.12-env -Xcc -isystem -Xcc /nix/store/ba2k0xm0m7vwgi7f0625kbxckgrx2zfs-libcxx-20.1.0+apple-sdk-26.0/include -Xcc -fmacro-prefix-map=/nix/store/ba2k0xm0m7vwgi7f0625kbxckgrx2zfs-libcxx-20.1.0+apple-sdk-26.0=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libcxx-20.1.0+apple-sdk-26.0 -Xcc -isystem -Xcc /nix/store/47d3ak31qp8qavc3w6np7p48ccylwqwd-compiler-rt-libc-21.1.8-dev/include -Xcc -fmacro-prefix-map=/nix/store/47d3ak31qp8qavc3w6np7p48ccylwqwd-compiler-rt-libc-21.1.8-dev=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-compiler-rt-libc-21.1.8-dev -Xcc -isystem -Xcc /nix/store/ab43gk9xl2ssnz3yzs484csd5axv1kqk-libxml2-2.15.1-dev/include -Xcc -fmacro-prefix-map=/nix/store/ab43gk9xl2ssnz3yzs484csd5axv1kqk-libxml2-2.15.1-dev=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libxml2-2.15.1-dev -Xcc -isystem -Xcc /nix/store/yamly6ym3hyi0589isqyb5w0y4n2fdbg-libiconv-109.100.2-dev/include -Xcc -fmacro-prefix-map=/nix/store/yamly6ym3hyi0589isqyb5w0y4n2fdbg-libiconv-109.100.2-dev=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libiconv-109.100.2-dev -Xcc -isystem -Xcc /nix/store/nq7w9cx2jhqxi2ha92clba1fjgqns1xg-libresolv-91-dev/include -Xcc -fmacro-prefix-map=/nix/store/nq7w9cx2jhqxi2ha92clba1fjgqns1xg-libresolv-91-dev=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libresolv-91-dev -Xcc -isystem -Xcc /nix/store/3ifp90k41wpp3pmy8wgc6iafc86xy24w-libsbuf-14.1.0-dev/include -Xcc -fmacro-prefix-map=/nix/store/3ifp90k41wpp3pmy8wgc6iafc86xy24w-libsbuf-14.1.0-dev=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libsbuf-14.1.0-dev -Xcc -Wno-error=unguarded-availability -Xcc -isystem -Xcc /nix/var/nix/builds/nix-18996-1432055527/build/libcxx/include/c++/v1 -Xcc -stdlib=libc++ -target-sdk-version 14.4 -parse-as-library -module-name Basic -cross-module-optimization -o /nix/var/nix/builds/nix-18996-1432055527/build/swift/bootstrapping1/SwiftCompilerSources/Basic.o
2026-02-01T08:35:36.3356980Z     1.	Swift version 5.10.1 (swift-5.10.1-RELEASE)
2026-02-01T08:35:36.3357080Z     2.	Compiling with the current language version
2026-02-01T08:35:36.3357410Z     Stack dump without symbol names (ensure you have llvm-symbolizer in your PATH or set the environment var `LLVM_SYMBOLIZER_PATH` to point to it):
2026-02-01T08:35:36.3357680Z     0  swift-frontend-unwrapped 0x0000000108ba0fa4 llvm::sys::PrintStackTrace(llvm::raw_ostream&, int) + 72
2026-02-01T08:35:36.3357860Z     1  swift-frontend-unwrapped 0x0000000108ba0040 llvm::sys::RunSignalHandlers() + 108
2026-02-01T08:35:36.3358010Z     2  swift-frontend-unwrapped 0x0000000108ba165c SignalHandler(int) + 384
2026-02-01T08:35:36.3358130Z     3  libsystem_platform.dylib 0x000000019e3c16a4 _sigtramp + 56
2026-02-01T08:35:36.3358490Z     4  swift-frontend-unwrapped 0x00000001043adedc swift::performFrontend(llvm::ArrayRef<char const*>, char const*, void*, swift::FrontendObserver*) + 700
2026-02-01T08:35:36.3358700Z     5  swift-frontend-unwrapped 0x000000010434ddb4 swift::mainEntry(int, char const**) + 3624
2026-02-01T08:35:36.3358930Z     6  dyld                     0x000000019dfe6b98 start + 6076
2026-02-01T08:35:36.3359060Z     [1141/1373] Linking CXX executable bin/swift-demangle-yamldump
2026-02-01T08:35:36.3359740Z     Warning: supplying the --target arm64-apple-macosx14.0 != arm64-apple-darwin argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
2026-02-01T08:35:36.3360220Z     [1142/1373] Building CXX object tools/swift-def-to-strings-converter/CMakeFiles/swift-def-to-strings-converter.dir/swift-def-to-strings-converter.cpp.o
2026-02-01T08:35:36.3360950Z     Warning: supplying the --target arm64-apple-macosx14.0 != arm64-apple-darwin argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
2026-02-01T08:35:36.3361030Z     ninja: build stopped: subcommand failed.
```
### Additional context

_No response_

### System metadata

IDK

github mac with detnix action, but I don't think this is detnix related?

### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/485876
