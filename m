From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove pre-21.05 migration code
Date: Fri, 14 Nov 2025 07:23:36 +0000
Message-ID: <454396.rc2526116748@nixpkgs.nixlore.dev>
In-Reply-To: <454396.patch.04c7c6d747d1@nixpkgs.nixlore.dev>
References: <454396@nixpkgs.nixlore.dev> <454396.patch.04c7c6d747d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454396#discussion_r2526116748
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/xterm.nix b/nixos/modules/services/x11/desktop-managers/xterm.nix
> @@ -4,40 +4,35 @@
> [...]
>    options = {
> -
>      services.xserver.desktopManager.xterm.enable = mkOption {
>        type = types.bool;
> -      default = versionOlder config.system.stateVersion "19.09" && xSessionEnabled;
> -      defaultText = literalExpression ''versionOlder config.system.stateVersion "19.09" && config.services.xserver.enable;'';
> +      default = xSessionEnabled;
> +      defaultText = literalExpression ''config.services.xserver.enable'';

Is there a specific time period in which these `stateVersion` checks should be dropped? Are all checks targeting 19.09 and below being dropped?
