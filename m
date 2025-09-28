From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cc-wrapper: always include libc++ in the search path
Date: Sun, 28 Sep 2025 20:06:40 +0000
Message-ID: <445095.rc2386314332@nixpkgs.nixlore.dev>
In-Reply-To: <445095.rc2366471421@nixpkgs.nixlore.dev>
References: <445095@nixpkgs.nixlore.dev> <445095.rc2366471421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445095#discussion_r2386314332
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

Using `-stdlib++-isystem` causes xz to fail to build. Using `-cxx-isystem` works. (Still bootstrapping.)

```
clang: warning: argument unused during compilation: '-stdlib++-isystem /nix/store/sj56s86jwq7cjdy0af2f3vy24pkh3zfy-bootstrap-stage0-libcxx/include/c++/v1' [-Wunused-command-line-argument]
```
