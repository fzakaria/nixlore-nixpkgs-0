From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] swift: 5.10.1 -> 6.2.4
Date: Wed, 02 Sep 2026 11:09:10 +0000
Message-ID: <557896.rc3913449927@nixpkgs.nixlore.dev>
In-Reply-To: <557896.rc3900330470@nixpkgs.nixlore.dev>
References: <557896@nixpkgs.nixlore.dev> <557896.rc3900330470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557896#discussion_r3913449927
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swift/by-name/ll/llvmPackages/package.nix b/pkgs/development/compilers/swift/by-name/ll/llvmPackages/package.nix
> @@ -0,0 +1,149 @@
> [...]
> +        # The stdenv passed in from the package set arguments is the Clang-based stdenv from `swift-packages.nix`.
> +        swiftLLDB.override { inherit stdenv; };
> +
> +      libllvm =
> +        let
> +          # The Swift build system expects to link statically against LLVM. Trying to link to the `libLLVM` shared
> +          # library causes `swift-frontend` to crash during the build on Linux.
> +          staticLibllvm = prev.libllvm.override { enableSharedLibraries = false; };

The debug symbols are huge. I don’t know how this can be reduced in size, unfortunately. The Swift build on Linux crashes in LLVM assertions when LLVM is dynamically linked.
