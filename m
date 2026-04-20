From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/buffyboard: fixes for 3.5.1
Date: Mon, 20 Apr 2026 15:36:27 +0000
Message-ID: <506376.rc3111842923@nixpkgs.nixlore.dev>
In-Reply-To: <506376.rc3110297262@nixpkgs.nixlore.dev>
References: <506376@nixpkgs.nixlore.dev> <506376.rc3110297262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506376#discussion_r3111842923
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/buffyboard.nix b/nixos/modules/services/hardware/buffyboard.nix
> @@ -68,6 +68,24 @@ in
>          type = types.submodule {
>            freeformType = ini.type;
>  
> +          options.keyboard.haptic_feedback = mkOption {
> +            type = types.nullOr types.bool;
> +            default = null;
> +            description = ''
> +              Enable or disable vibrations when pressing keys.

`options.services.buffyboard.settings.description` has this to say on the matter:

> Settings to include in /etc/buffyboard.conf.
> Every option here is strictly optional:
> Buffyboard will use its own baked-in defaults for those options left unset.

if `haptic_feedback = null`, then it won't appear in the generated ini file and buffyboard will choose its own default for that option.
