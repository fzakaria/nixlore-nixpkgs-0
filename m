From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/foot: add option xdg.serverAutostart, don't hardcode package
Date: Sat, 07 Mar 2026 15:28:50 +0000
Message-ID: <493708.rc2899890340@nixpkgs.nixlore.dev>
In-Reply-To: <493708.patch.712437666997@nixpkgs.nixlore.dev>
References: <493708@nixpkgs.nixlore.dev> <493708.patch.712437666997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493708#discussion_r2899890340
X-GitHub-Login: sternenseemann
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

I think this name is a little unclear, maybe
```suggestion
      defaultTerminalUseFootclient =
```

Or even better make `defaultTerminal` `nullOr (enum …)` with possible values `foot` and `footclient`.
