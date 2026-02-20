From: "phlip9" <phlip9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sgx-psw: 2.25 -> 2.27; sgx-azure-dcap-client: 1.12.3 -> 1.13.0-pre0; nixos/aesmd: unbreak; sgx-sdk: drop
Date: Fri, 20 Feb 2026 06:40:03 +0000
Message-ID: <489368.rc2831641898@nixpkgs.nixlore.dev>
In-Reply-To: <489368.rc2818910713@nixpkgs.nixlore.dev>
References: <489368@nixpkgs.nixlore.dev> <489368.rc2818910713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489368#discussion_r2831641898
X-GitHub-Login: phlip9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/sgx/psw/default.nix b/pkgs/os-specific/linux/sgx/psw/default.nix
> @@ -90,6 +90,12 @@ stdenv.mkDerivation rec {
> [...]
>      # build because the embedded zip file contents have different modified times.
>      ./cppmicroservices-no-mtime.patch
> +
> +    # CppMicroServices is failing to build with CMake 4 and GCC 15
> +    # - CMake 4 dropped support for <3.10, so bump the
> +    #   CMAKE_POLICY_VERSION_MINIMUM to 3.10
> +    # - Various header files now need `#include <cstdint>` to compile
> +    ./cppmicroservices-compat.patch

https://github.com/intel/confidential-computing.sgx/pull/1098
