From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: swift on darwin
Date: Wed, 28 Jan 2026 21:07:30 +0000
Message-ID: <483584.c3813938773@nixpkgs.nixlore.dev>
In-Reply-To: <483584@nixpkgs.nixlore.dev>
References: <483584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/483584#issuecomment-3813938773
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was playing around with this a bit.  I noticed that `bootstrapping0/bin/swift-frontend-unwrapped` would crash in the same way when run without args.  I disabled hardening (`NIX_HARDENING_ENABLE=`) and rebuilt everything and appeared to complete the build.  I then removed Basic.o, built again and got:
```
FAILED: bootstrapping1/SwiftCompilerSources/Basic.o /tmp/nix-shell.UFpTQV/build/swift/bootstrapping1/SwiftCompilerSources/Basic.o 
cd /tmp/nix-shell.UFpTQV/src/swift/SwiftCompilerSources && /tmp/nix-shell.UFpTQV/build/swift/bootstrapping0/bin/swiftc -c -o /tmp/nix-shell.UFpTQV/build/swift/bootstrapping1/SwiftCompilerSources/Basic.o -sdk /nix/store/8pk2m0fn7z5dlb86z5qlv1pxa8w68idx-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX14.4.sdk -I /tmp/nix-shell.UFpTQV/build/swift/bootstrapping0/bin/../lib -I /nix/store/8pk2m0fn7z5dlb86z5qlv1pxa8w68idx-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX14.4.sdk/usr/lib -target arm64-apple-macosx14.0 -module-name Basic -emit-module -emit-module-path /tmp/nix-shell.UFpTQV/build/swift/bootstrapping1/SwiftCompilerSources/Basic.swiftmodule -parse-as-library /private/tmp/nix-shell.UFpTQV/src/swift/SwiftCompilerSources/Sources/Basic/SourceLoc.swift /private/tmp/nix-shell.UFpTQV/src/swift/SwiftCompilerSources/Sources/Basic/Utils.swift -wmo -Xfrontend -validate-tbd-against-ir=none -Xfrontend -enable-experimental-cxx-interop -Xcc -std=c++17 -Xcc -UIBOutlet -Xcc -UIBAction -Xcc -UIBInspectable -Xfrontend -disable-implicit-string-processing-module-import -O -cross-module-optimization -Xcc -DNDEBUG -Xcc -I -Xcc /tmp/nix-shell.UFpTQV/src/llvm-project/llvm/include -Xcc -I -Xcc /tmp/nix-shell.UFpTQV/build/llvm/include -Xcc -I -Xcc /tmp/nix-shell.UFpTQV/src/llvm-project/clang/include -Xcc -I -Xcc /tmp/nix-shell.UFpTQV/build/llvm/tools/clang/include -Xcc -I -Xcc /private/tmp/nix-shell.UFpTQV/src/swift/include -Xcc -I -Xcc /tmp/nix-shell.UFpTQV/build/swift/SwiftCompilerSources/../include -I /tmp/nix-shell.UFpTQV/build/swift/bootstrapping1/SwiftCompilerSources
Warning: supplying the --target arm64-apple-macosx14.0 != arm64-apple-darwin argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
<unknown>:0: warning: the '-enable-experimental-cxx-interop' flag is deprecated; please pass '-cxx-interoperability-mode=' instead
<unknown>:0: note: Swift will maintain source compatibility for imported APIs based on the selected compatibility mode, so updating the Swift compiler will not change how APIs are imported
<unknown>:0: error: unable to load standard library for target 'arm64-apple-macosx14.0'
ninja: build stopped: subcommand failed.
bash-5.3$ bootstrapping0/bin/swift
swift-frontend            swift-frontend-unwrapped  swiftc                    
bash-5.3$ bootstrapping0/bin/swift-frontend-unwrapped 
<unknown>:0: error: unable to load standard library for target 'aarch64-apple-macosx15.0'
```
```
$ bootstrapping0/bin/swift-frontend-unwrapped 
<unknown>:0: error: unable to load standard library for target 'aarch64-apple-macosx15.0'
```
I wasn't super careful with my dev shell purity, so I'm going to try to reproduce this and keep investigating.  It's just a very slow process to do a fresh build, so I thought I'd post what I've found so far.
