From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] nixos/polkit: modernize, make pkexec wrapper opt-in
Date: Wed, 10 Jun 2026 22:12:52 +0000
Message-ID: <530106.rc3391859932@nixpkgs.nixlore.dev>
In-Reply-To: <530106.rc3391428146@nixpkgs.nixlore.dev>
References: <530106@nixpkgs.nixlore.dev> <530106.rc3391428146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530106#discussion_r3391859932
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/polkit.nix b/nixos/modules/security/polkit.nix
> @@ -58,25 +83,35 @@ in
> [...]
>  
> -    systemd.services.polkit.restartTriggers = [ config.system.path ];
> -    systemd.services.polkit.reloadTriggers = [
> -      config.environment.etc."polkit-1/rules.d/10-nixos.rules".source
> -    ];
> -    systemd.services.polkit.stopIfChanged = false;
> +    systemd.services.polkit = {
> +      restartTriggers = [ config.system.path ];

Yeah sorry, it took me a second to understand the path is there because of joined /share of packages. Can't drop that really.
