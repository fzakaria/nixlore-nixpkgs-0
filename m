From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cc-wrapper: always include libc++ in the search path
Date: Wed, 24 Sep 2025 21:19:53 +0000
Message-ID: <445095.rc2377105962@nixpkgs.nixlore.dev>
In-Reply-To: <445095.rc2366471421@nixpkgs.nixlore.dev>
References: <445095@nixpkgs.nixlore.dev> <445095.rc2366471421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445095#discussion_r2377105962
X-GitHub-Login: emilazy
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

> Is `SYSROOT` or `DEVELOPER_DIR` set and pointing to an SDK in the store? It works for me with a native toolchain.

No, it was with the normal Xcode SDK, outside of any Nix environment. But I see what’s going on here – it’s the file extension:
```
shion:/v/f/1/j/T/tmp.L6mt2HOXnQ
❭ cat test.c
#include <cstdint>

int main() {}

shion:/v/f/1/j/T/tmp.L6mt2HOXnQ
❭ clang test.c
test.c:1:10: fatal error: 'cstdint' file not found
    1 | #include <cstdint>
      |          ^~~~~~~~~
1 error generated.

shion:/v/f/1/j/T/tmp.L6mt2HOXnQ  1
❭ mv test.c test.cpp

shion:/v/f/1/j/T/tmp.L6mt2HOXnQ
❭ clang test.cpp

shion:/v/f/1/j/T/tmp.L6mt2HOXnQ
❭ 
```
So, the native toolchain does behave as I expected – it’ll use the C++ library include directory, but *only* for code that it thinks is C++, whether from `-x c++` or file extension. With your change here, C code would be able to see C++ headers directly too, which would be a divergence from the native toolchain.

The reason I brought up `-cxx-isystem` and `-stdlib++-isystem` is because they let us solve this problem:
```
shion:/v/f/1/j/T/tmp.exLD7JRuOy
❭ cat test.c
#include "test.h"

int main() {}

shion:/v/f/1/j/T/tmp.exLD7JRuOy
❭ ls cxxinclude
test.h

shion:/v/f/1/j/T/tmp.exLD7JRuOy
❭ clang -cxx-isystem cxxinclude test.c
test.c:1:10: fatal error: 'test.h' file not found
    1 | #include "test.h"
      |          ^~~~~~~~
1 error generated.

shion:/v/f/1/j/T/tmp.exLD7JRuOy  1
❭ mv test.c test.cpp

shion:/v/f/1/j/T/tmp.exLD7JRuOy
❭ clang -cxx-isystem cxxinclude test.cpp

shion:/v/f/1/j/T/tmp.exLD7JRuOy
❭ 
```
All we would need to do is use `-cxx-isystem` rather than `-isystem` in `libcxx-cxxflags` when the compiler is Clang, and we should match the native toolchain’s behaviour. `-stdlib++-isystem` would be the same except it’d respond to `-nostdinc++` – so that would be even closer to native toolchain behaviour.

Unfortunately, this wouldn’t help for GCC. I suppose that passing `--with-gxx-libcxx-include-dir=${lib.getInclude darwin.libcxx}/include/c++/v1` in `configureFlags` would probably do the trick there well enough – depending on how it interacts with `-nostdinc`, possibly.
