From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cc-wrapper: always include libc++ in the search path
Date: Mon, 22 Sep 2025 00:38:03 +0000
Message-ID: <445095.rc2366471421@nixpkgs.nixlore.dev>
In-Reply-To: <445095.patch.bd0dd33de11c@nixpkgs.nixlore.dev>
References: <445095@nixpkgs.nixlore.dev> <445095.patch.bd0dd33de11c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445095#discussion_r2366471421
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

This doesn’t quite seem right:
```
shion:/v/f/1/j/T/tmp.FU3kWEOHHp
❭ clang foo.c
foo.c:1:10: fatal error: 'cstdint' file not found
    1 | #include <cstdint>
      |          ^~~~~~~~~
1 error generated.
```
Even `#include <c++/v1/cstdint>` fails, because it tries to include other headers without that prefix.

We should certainly make `clang -x c` work, but I’m not sure this header behaviour is quite right?

BTW, there’s a `-stdlib++-isystem` and `-cxx-isystem` that probably do exactly what we want here, but they’re Clang‐only.
