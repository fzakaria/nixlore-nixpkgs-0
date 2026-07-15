From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/borgbackup: Add option `randomizedOffset`
Date: Wed, 15 Jul 2026 17:25:30 +0000
Message-ID: <478737.rc3589412375@nixpkgs.nixlore.dev>
In-Reply-To: <478737.patch.1d58e8b4c8e7@nixpkgs.nixlore.dev>
References: <478737@nixpkgs.nixlore.dev> <478737.patch.1d58e8b4c8e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478737#discussion_r3589412375
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/borgbackup.nix b/nixos/modules/services/backup/borgbackup.nix
> @@ -500,6 +501,20 @@ in
>                '';
>              };
>  
> +            randomizedOffset = lib.mkOption {
> +              default = "0";
> +              type = lib.types.str;

```suggestion
              default = 0;
              type = lib.types.either lib.types.unsigned lib.types.str;
```
or `int` if this can be negative, please test
