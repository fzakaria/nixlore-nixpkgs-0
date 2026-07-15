From: "trueNAHO" <trueNAHO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/borgbackup: Add option `randomizedOffset`
Date: Wed, 15 Jul 2026 17:33:44 +0000
Message-ID: <478737.rc3589463039@nixpkgs.nixlore.dev>
In-Reply-To: <478737.rc3589412375@nixpkgs.nixlore.dev>
References: <478737@nixpkgs.nixlore.dev> <478737.rc3589412375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478737#discussion_r3589463039
X-GitHub-Login: trueNAHO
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

> or `int` if this can be negative, please test

The existing `randomizedDelaySec` patterns listed in https://github.com/NixOS/nixpkgs/pull/494875 imply this `lib.types.int` normalization to be unprecedented, with `lib.types.str` and `lib.types.singleLineStr` being used instead. Improving this treewide would require finding all `systemd.time(7)`-dependant options, which sounds like a lot of work.
