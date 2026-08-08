From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: add functions to fish module
Date: Sat, 08 Aug 2026 21:13:02 +0000
Message-ID: <550580.rc3741662419@nixpkgs.nixlore.dev>
In-Reply-To: <550580.patch.3332411a5b88@nixpkgs.nixlore.dev>
References: <550580@nixpkgs.nixlore.dev> <550580.patch.3332411a5b88@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550580#discussion_r3741662419
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/fish.nix b/nixos/modules/programs/fish.nix
> @@ -131,6 +147,29 @@ in
> [...]
> +        default = { };
> +        type = with lib.types; attrsOf (either str path);
> +        description = ''
> +          Set of custom fish functions.
> +        '';
> +        example = lib.literalExpression ''
> +          "ll" = "ls -l $argv";
> +          "mcd -d 'Create a directory and set CWD'" = '''

I feel like it makes more sense to use a structured attribute set, with keys like name and description instead of expecting the user to use flags inside the attribute name.
