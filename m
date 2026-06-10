From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] nixos/polkit: modernize, make pkexec wrapper opt-in
Date: Wed, 10 Jun 2026 21:24:05 +0000
Message-ID: <530106.rc3391602466@nixpkgs.nixlore.dev>
In-Reply-To: <530106.rc3391453062@nixpkgs.nixlore.dev>
References: <530106@nixpkgs.nixlore.dev> <530106.rc3391453062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530106#discussion_r3391602466
X-GitHub-Login: GrimmTheShrimp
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

Yeah i think `stopIfChanged` can go and the `system.path` thing needs to stay (potentially moving to reload instead of restart)
