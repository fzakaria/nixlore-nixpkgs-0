From: "spacefrogg" <spacefrogg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] factor: deploy script reports its path (fixes 0.101 compat) + setting 0.101 as the default
Date: Wed, 10 Jun 2026 20:44:29 +0000
Message-ID: <527945.rc3391394447@nixpkgs.nixlore.dev>
In-Reply-To: <527945@nixpkgs.nixlore.dev>
References: <527945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527945#discussion_r3391394447
X-GitHub-Login: spacefrogg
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

Ehm, `callPackage` is constructed from `self`. So it should bring `buildFactorApplication` and `buildFactorVocab`, shouldn't it?
