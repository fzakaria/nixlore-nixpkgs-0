From: "Mistyttm" <Mistyttm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mautrix-discord: refactor
Date: Sat, 06 Jun 2026 11:45:02 +0000
Message-ID: <469813.rc3367231394@nixpkgs.nixlore.dev>
In-Reply-To: <469813.rc3329147964@nixpkgs.nixlore.dev>
References: <469813@nixpkgs.nixlore.dev> <469813.rc3329147964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469813#discussion_r3367231394
X-GitHub-Login: Mistyttm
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

Ah yes, thanks for calling that one out again. I should have fixed that now :)
