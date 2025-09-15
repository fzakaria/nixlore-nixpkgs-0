From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages.libunwind: fix static builds
Date: Mon, 15 Sep 2025 02:37:05 +0000
Message-ID: <443040.rc2347767234@nixpkgs.nixlore.dev>
In-Reply-To: <443040.rc2347756591@nixpkgs.nixlore.dev>
References: <443040@nixpkgs.nixlore.dev> <443040.rc2347756591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443040#discussion_r2347767234
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/libunwind/default.nix b/pkgs/development/compilers/llvm/common/libunwind/default.nix
> @@ -110,8 +110,8 @@ stdenv.mkDerivation (
>          ln -s $out/lib/libunwind.dll.a $out/lib/libunwind_shared.dll.a
>        ''
>        + lib.optionalString (doFakeLibgcc && !stdenv.hostPlatform.isWindows) ''
> -        ln -s $out/lib/libunwind.so $out/lib/libgcc_s.so
> -        ln -s $out/lib/libunwind.so $out/lib/libgcc_s.so.1
> +        ln -s $out/lib/libunwind.${stdenv.hostPlatform.extensions.library} $out/lib/libgcc_s.${stdenv.hostPlatform.extensions.library}
> +        ln -s $out/lib/libunwind.${stdenv.hostPlatform.extensions.library} $out/lib/libgcc_s.${stdenv.hostPlatform.extensions.library}.1

Ok, I've fixed it. It should now be better.
