From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] nixos/polkit: modernize, make pkexec wrapper opt-in
Date: Wed, 10 Jun 2026 21:21:49 +0000
Message-ID: <530106.rc3391591233@nixpkgs.nixlore.dev>
In-Reply-To: <530106.rc3391453062@nixpkgs.nixlore.dev>
References: <530106@nixpkgs.nixlore.dev> <530106.rc3391453062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530106#discussion_r3391591233
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/polkit.nix b/nixos/modules/security/polkit.nix
> @@ -58,25 +83,35 @@ in
> [...]
> -    ];
> -    systemd.services.polkit.stopIfChanged = false;
> +    systemd.services.polkit = {
> +      restartTriggers = [ config.system.path ];
> +      reloadTriggers = [
> +        config.environment.etc."polkit-1/rules.d/10-nixos.rules".source
> +      ];
> +      stopIfChanged = false;

The `system.path` trigger is presumably because polkit loads config files coming from packages on the system path, and there is no more granular thing that indicates that there might be changes in the set of those polkit config files.

This pattern is used in other places in nixos too.
