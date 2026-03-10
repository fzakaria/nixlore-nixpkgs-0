From: "Elec3137" <Elec3137@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/foot: add option xdg.serverAutostart, don't hardcode package
Date: Tue, 10 Mar 2026 18:02:29 +0000
Message-ID: <493708.rc2913529748@nixpkgs.nixlore.dev>
In-Reply-To: <493708.rc2900442375@nixpkgs.nixlore.dev>
References: <493708@nixpkgs.nixlore.dev> <493708.rc2900442375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493708#discussion_r2913529748
X-GitHub-Login: Elec3137
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/foot/default.nix b/nixos/modules/programs/foot/default.nix
> @@ -74,10 +89,22 @@ in
> [...]
>        systemPackages = [ cfg.package ];
>        etc."xdg/foot/foot.ini".source = settingsFormat.generate "foot.ini" cfg.settings;
> +
> +      etc."xdg/autostart/foot-server.desktop".source =
> +        lib.mkIf cfg.xdg.serverAutostart "${cfg.package}/share/applications/foot-server.desktop";
>      };
> +
> +    xdg.terminal-exec.settings.default = lib.mkIf (cfg.xdg.defaultTerminal != null) [

At this point? I think it isn't more convinient enough to be included. It's not even going to set the actual default terminal for most tools it seems.

I suppose I should scrap `xdg.defaultTerminal` and rename `xdg.serverAutostart` to `server.enable` like in it is in home-manager
