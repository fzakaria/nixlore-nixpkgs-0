From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Improve chicken and egg cross compilation
Date: Wed, 11 Nov 2026 21:28:51 +0000
Message-ID: <571984.rc4543389949@nixpkgs.nixlore.dev>
In-Reply-To: <571984.patch.fc6fcb09e782@nixpkgs.nixlore.dev>
References: <571984@nixpkgs.nixlore.dev> <571984.patch.fc6fcb09e782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571984#discussion_r4543389949
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/chicken/6/overrides.nix b/pkgs/development/compilers/chicken/6/overrides.nix
> @@ -22,6 +22,19 @@ let
> [...]
>  in
>  {
> +  # Upstream builds its components only for the host, for compiling against,
> +  # which leaves it empty when cross-compiling, yet the eggs using it load it
> +  # at run time, so it is built for the target, too.
> +  bind =
> +    old:
> +    lib.optionalAttrs (stdenv.hostPlatform != stdenv.buildPlatform) {

This is still a common pattern in nixpkgs, but I think it should technically use `!lib.systems.equals stdenv.buildPlatform stdenv.hostPlatform`.
