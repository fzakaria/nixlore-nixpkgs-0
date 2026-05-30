From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mautrix-discord: refactor
Date: Sat, 30 May 2026 18:43:05 +0000
Message-ID: <469813.rc3329147964@nixpkgs.nixlore.dev>
In-Reply-To: <469813.patch.4e861c2161d1@nixpkgs.nixlore.dev>
References: <469813@nixpkgs.nixlore.dev> <469813.patch.4e861c2161d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469813#discussion_r3329147964
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/mautrix-discord.nix b/nixos/modules/services/matrix/mautrix-discord.nix
> @@ -471,19 +235,27 @@ in
> [...]
> +          UMask = "027";
> +          PermissionsStartOnly = true;
>  
>            User = "mautrix-discord";
>            Group = "mautrix-discord";
>  
> +          ExecStartPost = ''
> +            ${pkgs.coreutils}/bin/chown :mautrix-discord-registration '${registrationFile}'

as I explained in https://github.com/NixOS/nixpkgs/pull/525629 this group should not be used. synapse should be added to the mautrix-discord group.

once you remove this  I believe you can remove permissionstartonly = true
