From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cling: 1.0 -> 1.2
Date: Thu, 04 Sep 2025 18:33:56 +0000
Message-ID: <439741.rc2323111594@nixpkgs.nixlore.dev>
In-Reply-To: <439741.rc2317471151@nixpkgs.nixlore.dev>
References: <439741@nixpkgs.nixlore.dev> <439741.rc2317471151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439741#discussion_r2323111594
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/cling/package.nix b/pkgs/by-name/cl/cling/package.nix
> @@ -150,15 +145,15 @@ let
> [...]
> -    "${lib.getDev llvmPackages_13.libcxx}/include/c++/v1"
> +    "${lib.getDev llvmPackages_18.libcxx}/include/c++/v1"
>      "-L"
> -    "${llvmPackages_13.libcxx}/lib"
> +    "${llvmPackages_18.libcxx}/lib"
>      "-l"
> -    "${llvmPackages_13.libcxx}/lib/libc++${stdenv.hostPlatform.extensions.sharedLibrary}"
> +    "${llvmPackages_18.libcxx}/lib/libc++${stdenv.hostPlatform.extensions.sharedLibrary}"

`clangStdenv` doesn’t imply the use of libstdc++ vs. libc++, only the C compiler; it keeps the default C++ library for the platform. (`libcxxStdenv` explicitly picks the combination of Clang and libc++.)

The C++ standard library is ABI‐sensitive, so mixing different versions of libc++, or libstdc++ with libc++, can cause compatibility issues. However, libc++’s headers only work with a specific range of Clang versions, but can be used to target later versions of the library. So it is correct to use a specific include directory here, but you generally want to ensure the use of the same version to actually link with.

That’s why it probably doesn’t make sense to have a separate `useLLVMLibcxx` here, as opposed to conditioning on the platform (and hence why I dropped it in my PR). So, in that case, `stdenv.cc.libcxx` would be non‐`null` exactly when the platform uses libc++, and you’d want to link with that version while using the headers from Cling’s version of LLVM.

Anyway, this is all stuff you don’t have to think about if you reuse our existing wrapper logic, ideally :) And in this case hopefully the things Cling builds don’t link with much, so the scope for problems is limited. But generally linking against a specific C++ standard library isn’t too reliable (and indeed problems with mixing them in obscure cases are what is driving us to switch to linking against the system‐provided library from the SDK on Darwin).
