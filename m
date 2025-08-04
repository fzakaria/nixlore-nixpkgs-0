From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: fix pkgsLLVM
Date: Mon, 04 Aug 2025 17:18:14 +0000
Message-ID: <429745.rc2252142857@nixpkgs.nixlore.dev>
In-Reply-To: <429745.rc2251320166@nixpkgs.nixlore.dev>
References: <429745@nixpkgs.nixlore.dev> <429745.rc2251320166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429745#discussion_r2252142857
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/rustc.nix b/pkgs/development/compilers/rust/rustc.nix
> @@ -101,7 +101,9 @@ stdenv.mkDerivation (finalAttrs: {
>          (stdenv.hostPlatform.isLinux && !withBundledLLVM && !stdenv.targetPlatform.isFreeBSD && useLLVM)
>          "--push-state --as-needed -L${llvmPackages.libcxx}/lib -lc++ -lc++abi -lLLVM-${lib.versions.major llvmPackages.llvm.version} --pop-state"
>      ++ optional (stdenv.hostPlatform.isDarwin && !withBundledLLVM) "-lc++ -lc++abi"
> -    ++ optional stdenv.hostPlatform.isFreeBSD "-rpath ${llvmPackages.libunwind}/lib"
> +    ++ optional (
> +      with stdenv.hostPlatform; isFreeBSD || (isLinux && useLLVM && !withBundledLLVM)

Probably but what if someone sets `useLLVM` to false on FreeBSD? Or how does setting `withBundledLLVM` on BSD change things?
