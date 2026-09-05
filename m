From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: add functions to fish module
Date: Sat, 05 Sep 2026 01:30:22 +0000
Message-ID: <550580.rc3939000194@nixpkgs.nixlore.dev>
In-Reply-To: <550580.patch.3332411a5b88@nixpkgs.nixlore.dev>
References: <550580@nixpkgs.nixlore.dev> <550580.patch.3332411a5b88@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550580#discussion_r3939000194
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/fish.nix b/nixos/modules/programs/fish.nix
> @@ -259,6 +314,21 @@ in
> [...]
>        }
>  
> +      {
> +        etc = lib.mapAttrs' (name: value: {
> +          name = "fish/functions/${name}.fish";
> +          value.source =
> +            let
> +              modifiers = lib.join " " (lib.cli.toCommandLineGNU { } value.modifiers);

```suggestion
              modifiers = lib.cli.toCommandLineShellGNU { } value.modifiers;
```
