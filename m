From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cc-wrapper: always include libc++ in the search path
Date: Mon, 22 Sep 2025 13:33:08 +0000
Message-ID: <445095.rc2368426053@nixpkgs.nixlore.dev>
In-Reply-To: <445095.rc2366471421@nixpkgs.nixlore.dev>
References: <445095@nixpkgs.nixlore.dev> <445095.rc2366471421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445095#discussion_r2368426053
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/cc-wrapper.sh b/pkgs/build-support/cc-wrapper/cc-wrapper.sh
> @@ -140,6 +140,20 @@ if [ "$NIX_ENFORCE_NO_NATIVE_@suffixSalt@" = 1 ]; then
> [...]
> +# as the default sysroot on Darwin, not having the libc++ headers causes them not
> +# to be found when `clang` is used to compile C++ code. This happens with various
> +# build systems such as Bazel and SwiftPM. It can also happen when Swift tries to
> +# import code or headers that use C++ (because Swift will try to compile the code
> +# with just `clang` instead of using `clang++`.
> +if [[ "$isCxx" = 0 && "@darwinMinVersion@" ]]; then
> +    # This duplicates the behavior of a native toolchain, which can find the
> +    # libc++ headers but requires `-lc++` to be specified explicitly when linking.

> My test was with Xcode Clang

Is `SYSROOT` or `DEVELOPER_DIR` set and pointing to an SDK in the store? It works for me with a native toolchain.

```shell
$ command -v clang
/usr/bin/clang
$ xcrun --find clang
/Applications/Xcode.app/Contents/Developer/Toolchains/XcodeDefault.xctoolchain/usr/bin/clang
$ clang -v
Apple clang version 17.0.0 (clang-1700.3.19.1)
Target: arm64-apple-darwin25.0.0
Thread model: posix
InstalledDir: /Applications/Xcode.app/Contents/Developer/Toolchains/XcodeDefault.xctoolchain/usr/bin
$ clang test.cpp -c -o test.o
$ clang test.o -o test -lc++
$ ./test
value: 1
value: 2
value: 3
value: 4
```

> `-stdlib++-isystem` is precisely there to tell Clang where the headers for the C++ standard library are. I think it would make `-x c++` work exactly as expected. But it’s not an option with GCC.

This change is leveraging the wrapper’s support for sourcing the libc++ flags in `nix-support/libcxx-cxxflags`. If using `-stdlib++-isystem` is the correct way to specify the location to the C++ headers, the wrapper should be updated to use that instead with Clang, but that’s more appropriately done in another PR.
