From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell.compiler.ghc902Binary: bump LLVM by wrapping `opt(1)`
Date: Sun, 07 Sep 2025 10:20:49 +0000
Message-ID: <440271.rc2328613106@nixpkgs.nixlore.dev>
In-Reply-To: <440271.patch.fb5a523d141f@nixpkgs.nixlore.dev>
References: <440271@nixpkgs.nixlore.dev> <440271.patch.fb5a523d141f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440271#discussion_r2328613106
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
> @@ -132,8 +130,8 @@ in
>          inherit (buildPackages.python311Packages) sphinx; # a distutils issue with 3.12
>          python3 = buildPackages.python311; # so that we don't have two of them
>          inherit (buildPackages.darwin) autoSignDarwinBinariesHook xattr;
> -        buildTargetLlvmPackages = pkgsBuildTarget.llvmPackages_12;
> -        llvmPackages = pkgs.llvmPackages_12;
> +        buildTargetLlvmPackages = null;

Is your LLVM removal change ready to merge? If not we could change these to `null` in that PR given that we can technically still support this for the moment.
