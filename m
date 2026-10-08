From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/restic: Add noCache option to backups
Date: Thu, 08 Oct 2026 15:53:39 +0000
Message-ID: <556595.rc4221194484@nixpkgs.nixlore.dev>
In-Reply-To: <556595.patch.2495df39437e@nixpkgs.nixlore.dev>
References: <556595@nixpkgs.nixlore.dev> <556595.patch.2495df39437e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556595#discussion_r4221194484
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/restic.nix b/nixos/modules/services/backup/restic.nix
> @@ -398,7 +406,8 @@ in
>            "--what='sleep'"
>            "--why=${lib.escapeShellArg "Scheduled backup ${name}"} "
>          ];
> -        resticCmd = "${lib.optionalString backup.inhibitsSleep inhibitCmd}${lib.getExe backup.package}${extraOptions}";
> +        cacheFlag = lib.optionalString backup.noCache " --no-cache";
> +        resticCmd = "${lib.optionalString backup.inhibitsSleep inhibitCmd}${lib.getExe backup.package}${extraOptions}${cacheFlag}";

As a next step we should use a list here
