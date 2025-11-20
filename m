From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: fix eval for native LLVM
Date: Thu, 20 Nov 2025 15:10:34 +0000
Message-ID: <463361.rc2546463865@nixpkgs.nixlore.dev>
In-Reply-To: <463361.rc2546241634@nixpkgs.nixlore.dev>
References: <463361@nixpkgs.nixlore.dev> <463361.rc2546241634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463361#discussion_r2546463865
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/bintools.nix b/pkgs/development/compilers/llvm/common/bintools.nix
> @@ -15,6 +15,8 @@ let
>  in
>  runCommand "llvm-binutils-${version}"
>    {
> +    pname = "llvm-binutils";
> +    inherit version;

Because the nixpkgs configuration fails here with missing attribute errors and it's needed for #463395
https://github.com/NixOS/nixpkgs/blob/411faf46e2c88c284c8ecaee890d61eab4c28f83/pkgs/stdenv/linux/default.nix#L559-L560
