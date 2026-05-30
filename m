From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/seerr: use lib.mkStateRevisionOption
Date: Sat, 30 May 2026 20:54:58 +0000
Message-ID: <509450.rc3329309580@nixpkgs.nixlore.dev>
In-Reply-To: <509450.patch.4a2b484ec82f@nixpkgs.nixlore.dev>
References: <509450@nixpkgs.nixlore.dev> <509450.patch.4a2b484ec82f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509450#discussion_r3329309580
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/seerr.nix b/nixos/modules/services/misc/seerr.nix
> @@ -39,8 +39,20 @@ in
> [...]
> +    stateRevision = lib.mkStateRevisionOption config "Seerr" {
> +      "26.05" = ''
> +        Move {file}`/var/lib/private/jellyseerr/config` to
> +        {file}`/var/lib/private/seerr`, if you have not set
> +        {option}`services.seerr.configDir`. (If you have set
> +        {option}`services.seerr.configDir`, you should also have forced
> +        {option}`systemd.services.seerr.serviceConfig.StateDirectory`, and in
> +        that case `stateRevision` does not affect your configuration.)

You could test this property by setting `stateRevision` to `abort "unexpected stateRevision use"` and then evaluating with the module enabled.
