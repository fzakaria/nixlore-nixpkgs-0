From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] factor: deploy script reports its path (fixes 0.101 compat) + setting 0.101 as the default
Date: Thu, 11 Jun 2026 07:37:14 +0000
Message-ID: <527945.rc3394112123@nixpkgs.nixlore.dev>
In-Reply-To: <527945.rc3391394447@nixpkgs.nixlore.dev>
References: <527945@nixpkgs.nixlore.dev> <527945.rc3391394447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527945#discussion_r3394112123
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/factor-packages.nix b/pkgs/top-level/factor-packages.nix
> @@ -20,15 +20,20 @@ let
>  
>        inherit factor-unwrapped;
>  
> -      factor-lang = callPackage ../development/compilers/factor-lang/wrapper.nix { };
> +      factor-lang = callPackage ../development/compilers/factor-lang/wrapper.nix {
> +        inherit (self) buildFactorApplication buildFactorVocab;

This was a bit back, but I feel like I tried that & something wasn’t working. I will look again tho…
