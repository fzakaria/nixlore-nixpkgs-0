From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/power-management: add bootCommands and pre-shutdown hooks
Date: Sun, 23 Nov 2025 01:54:55 +0000
Message-ID: <447426.rc2553700651@nixpkgs.nixlore.dev>
In-Reply-To: <447426.patch.59aab770201b@nixpkgs.nixlore.dev>
References: <447426@nixpkgs.nixlore.dev> <447426.patch.59aab770201b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447426#discussion_r2553700651
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/power-management.nix b/nixos/modules/config/power-management.nix
> @@ -13,26 +19,29 @@ in
> [...]
>  
> -      resumeCommands = lib.mkOption {
> -        type = lib.types.lines;
> +      resumeCommands = mkOption {
> +        type = types.lines;
>          default = "";
> +        example = literalExpression ''
> +          "''${pkgs.pulseaudio}/bin/pactl set-sink-volume @DEFAULT_SINK@ 75%"

This is a really opinionated example. Is there nothing generic we can write here?
