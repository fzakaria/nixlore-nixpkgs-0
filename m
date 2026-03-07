From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/foot: add option xdg.serverAutostart, don't hardcode package
Date: Sat, 07 Mar 2026 20:16:38 +0000
Message-ID: <493708.rc2900442375@nixpkgs.nixlore.dev>
In-Reply-To: <493708.patch.712437666997@nixpkgs.nixlore.dev>
References: <493708@nixpkgs.nixlore.dev> <493708.patch.712437666997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493708#discussion_r2900442375
X-GitHub-Login: sternenseemann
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

Question is of course whether it's actually enough of an increased convenience setting `programs.foot.xdg.defaultTerminal` compared to `xdg.terminal-exec.settings.default` to justify this?
