From: "Elec3137" <Elec3137@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/foot: add option xdg.serverAutostart, don't hardcode package
Date: Tue, 03 Mar 2026 19:15:39 +0000
Message-ID: <493708.rc2880029647@nixpkgs.nixlore.dev>
In-Reply-To: <493708.rc2879894959@nixpkgs.nixlore.dev>
References: <493708@nixpkgs.nixlore.dev> <493708.rc2879894959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493708#discussion_r2880029647
X-GitHub-Login: Elec3137
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/foot/default.nix b/nixos/modules/programs/foot/default.nix
> @@ -83,9 +83,12 @@ in
>          lib.mkIf cfg.serverAutostart "${cfg.package}/share/applications/foot-server.desktop";
>      };
>  
> -    xdg.terminal-exec.settings.default = lib.mkIf cfg.defaultTerminal [
> -      (if config.programs.foot.serverAutostart then "footclient.desktop" else "foot.desktop")
> -    ];
> +    xdg.terminal-exec = lib.mkIf cfg.defaultTerminal {
> +      enable = true;

The other option is to require the user to enable an obscure module to make this setting work. I think it makes sense to enable `xdg.terminal-exec` if a user wants to set a default terminal; otherwise it would cause confusion since it does nothing.
I could add an assert to make sure `xdg.terminal-exec` is enabled if `defaultTerminal` is, instead of just enabling it?
