From: "folliehiyuki" <folliehiyuki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libkrunfw: 5.5.0 -> 5.6.2, enable darwin support, add maintainer quinneden
Date: Fri, 04 Dec 2026 06:34:39 +0000
Message-ID: <566929.rc4796339231@nixpkgs.nixlore.dev>
In-Reply-To: <566929.rc4567772432@nixpkgs.nixlore.dev>
References: <566929@nixpkgs.nixlore.dev> <566929.rc4567772432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566929#discussion_r4796339231
X-GitHub-Login: folliehiyuki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libkrunfw/package.nix b/pkgs/by-name/li/libkrunfw/package.nix
> @@ -50,11 +52,13 @@ stdenv.mkDerivation (finalAttrs: {
>      perl
>      python3
>      python3.pkgs.pyelftools
> +  ]
> +  ++ lib.optionals stdenv.hostPlatform.isDarwin [
> +    lld
> +    llvm

I think this is due to the project's Makefile using clang when `MACOS_BUILDER=native`. Maybe the author doesn't want to overwrite all the `KERNEL_*` variables.

Ref: https://github.com/libkrun/libkrunfw/blob/0197bbc420fdeed30831065ee83bc7450e23db03/Makefile#L95
