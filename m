From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/foot: add option xdg.serverAutostart, don't hardcode package
Date: Tue, 03 Mar 2026 18:33:08 +0000
Message-ID: <493708.rc2879890165@nixpkgs.nixlore.dev>
In-Reply-To: <493708.patch.712437666997@nixpkgs.nixlore.dev>
References: <493708@nixpkgs.nixlore.dev> <493708.patch.712437666997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493708#discussion_r2879890165
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/foot/default.nix b/nixos/modules/programs/foot/default.nix
> @@ -74,10 +78,21 @@ in
> [...]
> +      etc."xdg/autostart/foot-server.desktop".source =
> +        lib.mkIf cfg.serverAutostart "${cfg.package}/share/applications/foot-server.desktop";
>      };
> +
> +    xdg.terminal-exec = lib.mkIf cfg.defaultTerminal {
> +      enable = true;
> +      settings.default = [
> +        (if config.programs.foot.serverAutostart then "footclient.desktop" else "foot.desktop")

One problem with this is that users may not want to start the foot server via XDG autostart, but still use footclient for terminal exec.
