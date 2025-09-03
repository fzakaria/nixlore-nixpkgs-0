From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cling: 1.0 -> 1.2
Date: Wed, 03 Sep 2025 00:25:57 +0000
Message-ID: <439741.rc2317471151@nixpkgs.nixlore.dev>
In-Reply-To: <439741.patch.22c7d6a3d7d4@nixpkgs.nixlore.dev>
References: <439741@nixpkgs.nixlore.dev> <439741.patch.22c7d6a3d7d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439741#discussion_r2317471151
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

These should probably use `stdenv.cc.libcxx`, as the libc++ libraries are backwards‐compatible with older headers but mixing the library versions is a bad idea. (Not a blocker, as it’s not a new problem.)
