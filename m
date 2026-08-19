From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zig: fix build with `pkgsLLVM`
Date: Wed, 19 Aug 2026 22:54:09 +0000
Message-ID: <552872.rc3817335878@nixpkgs.nixlore.dev>
In-Reply-To: <552872.rc3817069626@nixpkgs.nixlore.dev>
References: <552872@nixpkgs.nixlore.dev> <552872.rc3817069626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552872#discussion_r3817335878
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/zig/generic.nix b/pkgs/development/compilers/zig/generic.nix
> @@ -58,6 +58,8 @@ stdenv.mkDerivation (finalAttrs: {
>      (lib.cmakeFeature "ZIG_TARGET_MCPU" "baseline")
>      # always link against static build of LLVM
>      (lib.cmakeBool "ZIG_STATIC_LLVM" true)
> +    # use Zig's CMake logic to find the target libraries
> +    (lib.cmakeBool "ZIG_USE_LLVM_CONFIG" (stdenv.buildPlatform == stdenv.hostPlatform))

It isn't, I think relying on `useLLVM` is better here.
