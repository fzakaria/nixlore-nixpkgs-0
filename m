From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: fix pkgsLLVM
Date: Thu, 31 Jul 2025 15:52:54 +0000
Message-ID: <429745.rc2245778496@nixpkgs.nixlore.dev>
In-Reply-To: <429745.rc2244685927@nixpkgs.nixlore.dev>
References: <429745@nixpkgs.nixlore.dev> <429745.rc2244685927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429745#discussion_r2245778496
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/rustc.nix b/pkgs/development/compilers/rust/rustc.nix
> @@ -103,6 +103,9 @@ stdenv.mkDerivation (finalAttrs: {
>      ++ optional (stdenv.hostPlatform.isDarwin && !withBundledLLVM) "-lc++ -lc++abi"
>      ++ optional stdenv.hostPlatform.isFreeBSD "-rpath ${llvmPackages.libunwind}/lib"
>      ++ optional stdenv.hostPlatform.isDarwin "-rpath ${llvmSharedForHost.lib}/lib"
> +    ++ optional (
> +      stdenv.hostPlatform.isLinux && useLLVM && !withBundledLLVM

Probably
