From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/foot: add option xdg.serverAutostart, don't hardcode package
Date: Sat, 07 Mar 2026 20:16:00 +0000
Message-ID: <493708.rc2900441227@nixpkgs.nixlore.dev>
In-Reply-To: <493708.patch.712437666997@nixpkgs.nixlore.dev>
References: <493708@nixpkgs.nixlore.dev> <493708.patch.712437666997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493708#discussion_r2900441227
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/foot/default.nix b/nixos/modules/programs/foot/default.nix
> @@ -74,10 +89,22 @@ in
> [...]
> +        lib.mkIf cfg.xdg.serverAutostart "${cfg.package}/share/applications/foot-server.desktop";
>      };
> +
> +    xdg.terminal-exec.settings.default = lib.mkIf (cfg.xdg.defaultTerminal != null) [
> +      cfg.xdg.defaultTerminal
> +    ];
> +
> +    warnings = lib.optional (cfg.defaultTerminal != null && !config.xdg.terminal-exec.enable) ''

It's maybe worth adding a warning for server autostart and default terminal "foot"?
