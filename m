From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/userborn: manage /etc/sub{u,g}id
Date: Tue, 28 Jul 2026 12:14:39 +0000
Message-ID: <508608.rc3665390052@nixpkgs.nixlore.dev>
In-Reply-To: <508608.rc3653399390@nixpkgs.nixlore.dev>
References: <508608@nixpkgs.nixlore.dev> <508608.rc3653399390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508608#discussion_r3665390052
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/userborn.nix b/nixos/modules/services/system/userborn.nix
> @@ -181,24 +232,76 @@ in
> [...]
> -            if userCfg.mutableUsers then
> -              # Store the config somewhere for the next invocation
> -              [
> -                "${pkgs.coreutils}/bin/ln -sf ${userbornConfigJson} ${previousConfigPath}"
> -              ]
> -            else
> +          ExecStartPost = lib.mkMerge [
> +            (lib.mkIf userCfg.mutableUsers [

right, that was a left-over, simplified it.
