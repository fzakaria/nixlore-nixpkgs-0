From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cc-wrapper: always include libc++ in the search path
Date: Wed, 24 Sep 2025 21:20:42 +0000
Message-ID: <445095.rc2377107330@nixpkgs.nixlore.dev>
In-Reply-To: <445095.rc2366471421@nixpkgs.nixlore.dev>
References: <445095@nixpkgs.nixlore.dev> <445095.rc2366471421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445095#discussion_r2377107330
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

(Also I do think we should do this for all Clang, since it’s just a nice move in the direction of less wrapper logic and more telling the compiler drivers what we actually want. I’m happy to run Linux builds to test the effect there, and Darwin builds too.)
