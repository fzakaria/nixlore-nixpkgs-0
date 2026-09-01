From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] swift: 5.10.1 -> 6.2.4
Date: Tue, 01 Sep 2026 02:51:40 +0000
Message-ID: <557896.rc3900330470@nixpkgs.nixlore.dev>
In-Reply-To: <557896.patch.aadf094af612@nixpkgs.nixlore.dev>
References: <557896@nixpkgs.nixlore.dev> <557896.patch.aadf094af612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557896#discussion_r3900330470
X-GitHub-Login: booxter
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

There's probably nothing to do about it, but I will note that it was a bit surprising to see a 15GB+ derivation being pulled for `clang`. (Most of it is `debug`.) I assume that's expected.
