From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libkrunfw: 5.5.0 -> 5.6.2, enable darwin support, add maintainer quinneden
Date: Fri, 13 Nov 2026 19:36:42 +0000
Message-ID: <566929.rc4567772432@nixpkgs.nixlore.dev>
In-Reply-To: <566929.patch.f253937bf4e9@nixpkgs.nixlore.dev>
References: <566929@nixpkgs.nixlore.dev> <566929.patch.f253937bf4e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566929#discussion_r4567772432
X-GitHub-Login: NickCao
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

Can we not use gcc too on darwin?
