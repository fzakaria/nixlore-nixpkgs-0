From: "aslibman" <aslibman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bat: genericize shell init for bat-extras packages
Date: Mon, 30 Mar 2026 00:36:55 +0000
Message-ID: <504544.rc3007046871@nixpkgs.nixlore.dev>
In-Reply-To: <504544.rc3006031285@nixpkgs.nixlore.dev>
References: <504544@nixpkgs.nixlore.dev> <504544.rc3006031285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504544#discussion_r3007046871
X-GitHub-Login: aslibman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/bat.nix b/nixos/modules/programs/bat.nix
> @@ -112,17 +85,23 @@ in
> [...]
> -    programs = {
> -      bash = mkIf (!config.programs.fish.enable) {
> -        interactiveShellInit = shellInit "bash";
> +    programs =
> +      let
> +        shellInit =
> +          shell:
> +          concatMapStrings (pkg: if pkg ? shellInit then pkg.shellInit shell else "") cfg.extraPackages;

> assume that bat packages are always supposed to have it and just skip the condition entirely

Lemme just do this - one sec
