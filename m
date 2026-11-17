From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/pelican-panel: miscellaneous options and changes
Date: Tue, 17 Nov 2026 14:15:32 +0000
Message-ID: <589472.rc4600786622@nixpkgs.nixlore.dev>
In-Reply-To: <589472.patch.c9e0ef2795c5@nixpkgs.nixlore.dev>
References: <589472@nixpkgs.nixlore.dev> <589472.patch.c9e0ef2795c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589472#discussion_r4600786622
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/pelican-panel.nix b/nixos/modules/services/misc/pelican-panel.nix
> @@ -345,10 +395,10 @@ in
> [...]
> -              User = "pelican";
> -              Group = "pelican";
> -              WorkingDirectory = "/var/lib/pelican/www";
> -              ExecStart = "${php}/bin/php artisan schedule:run";
> +              User = cfg.user;
> +              Group = cfg.group;
> +              WorkingDirectory = "${cfg.stateDir}/www";
> +              ExecStart = "${cfg.phpPackage}/bin/php artisan schedule:run";

```suggestion
              ExecStart = "${lib.getExe cfg.phpPackage} artisan schedule:run";
```
