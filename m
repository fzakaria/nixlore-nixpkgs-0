From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: fix pkgsLLVM
Date: Thu, 31 Jul 2025 08:15:55 +0000
Message-ID: <429745.rc2244685927@nixpkgs.nixlore.dev>
In-Reply-To: <429745.patch.37c260304c5a@nixpkgs.nixlore.dev>
References: <429745@nixpkgs.nixlore.dev> <429745.patch.37c260304c5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429745#discussion_r2244685927
X-GitHub-Login: alyssais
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

Shouldn't we combine this with the identical one for FreeBSD above? It's also useLLVM.
