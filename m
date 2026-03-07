From: "Elec3137" <Elec3137@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/foot: add option xdg.serverAutostart, don't hardcode package
Date: Sat, 07 Mar 2026 15:38:21 +0000
Message-ID: <493708.rc2899904215@nixpkgs.nixlore.dev>
In-Reply-To: <493708.rc2899890340@nixpkgs.nixlore.dev>
References: <493708@nixpkgs.nixlore.dev> <493708.rc2899890340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493708#discussion_r2899904215
X-GitHub-Login: Elec3137
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/foot/default.nix b/nixos/modules/programs/foot/default.nix
> @@ -48,6 +48,17 @@ in
>        };
>      };
>  
> +    xdg = {
> +      serverAutostart = lib.mkEnableOption "starting the foot server via xdg-autostart";
> +
> +      defaultTerminal = lib.mkEnableOption "foot as the default for terminal-exec";
> +      defaultTerminalClient =

> Or even better make `defaultTerminal` `nullOr (enum …)` with possible values `foot` and `footclient`.

~~In that case could the default be determined by `cfg.xdg.serverAutostart` or should it just be `null`?~~
I've made it null since otherwise it'd be confusingly implicit.
