From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/foot: add option xdg.serverAutostart, don't hardcode package
Date: Tue, 03 Mar 2026 18:34:19 +0000
Message-ID: <493708.rc2879894959@nixpkgs.nixlore.dev>
In-Reply-To: <493708.patch.712437666997@nixpkgs.nixlore.dev>
References: <493708@nixpkgs.nixlore.dev> <493708.patch.712437666997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493708#discussion_r2879894959
X-GitHub-Login: sternenseemann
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

This shouldn't implicitly enable it…
