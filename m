From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bat: genericize shell init for bat-extras packages
Date: Mon, 30 Mar 2026 01:50:11 +0000
Message-ID: <504544.rc3007154263@nixpkgs.nixlore.dev>
In-Reply-To: <504544.patch.c61c7418d066@nixpkgs.nixlore.dev>
References: <504544@nixpkgs.nixlore.dev> <504544.patch.c61c7418d066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504544#discussion_r3007154263
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/bat.nix b/nixos/modules/programs/bat.nix
> @@ -112,17 +85,21 @@ in
> [...]
>      };
>  
> -    programs = {
> -      bash = mkIf (!config.programs.fish.enable) {
> -        interactiveShellInit = shellInit "bash";
> +    programs =
> +      let
> +        shellInit = shell: concatMapStrings (pkg: pkg.shellInit shell) cfg.extraPackages;

Is it maybe worth adding an assertion that checks if all packages in extraPackages have the necessary passthru attributes expected of bat scripts?
