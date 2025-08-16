From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: fix pkgsLLVM
Date: Sat, 16 Aug 2025 12:22:56 +0000
Message-ID: <429745.rc2280402524@nixpkgs.nixlore.dev>
In-Reply-To: <429745.patch.37c260304c5a@nixpkgs.nixlore.dev>
References: <429745@nixpkgs.nixlore.dev> <429745.patch.37c260304c5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429745#discussion_r2280402524
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/rustc.nix b/pkgs/development/compilers/rust/rustc.nix
> @@ -101,7 +101,7 @@ stdenv.mkDerivation (finalAttrs: {
>          (stdenv.hostPlatform.isLinux && !withBundledLLVM && !stdenv.targetPlatform.isFreeBSD && useLLVM)
>          "--push-state --as-needed -L${llvmPackages.libcxx}/lib -lc++ -lc++abi -lLLVM-${lib.versions.major llvmPackages.llvm.version} --pop-state"
>      ++ optional (stdenv.hostPlatform.isDarwin && !withBundledLLVM) "-lc++ -lc++abi"
> -    ++ optional stdenv.hostPlatform.isFreeBSD "-rpath ${llvmPackages.libunwind}/lib"
> +    ++ optional (useLLVM && !withBundledLLVM) "-rpath ${llvmPackages.libunwind}/lib"

In FreeBSD, we can try adding LLVM libunwind to buildInputs instead of setting rpath here. If moving libunwind to buildInputs works, we can remove it.
