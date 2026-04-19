From: "bmillwood" <bmillwood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/seerr: use lib.mkStateRevisionOption
Date: Sun, 19 Apr 2026 21:59:29 +0000
Message-ID: <509450.rc3107573010@nixpkgs.nixlore.dev>
In-Reply-To: <509450.patch.4a2b484ec82f@nixpkgs.nixlore.dev>
References: <509450@nixpkgs.nixlore.dev> <509450.patch.4a2b484ec82f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509450#discussion_r3107573010
X-GitHub-Login: bmillwood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/seerr.nix b/nixos/modules/services/misc/seerr.nix
> @@ -39,8 +39,20 @@ in
> [...]
> +    stateVersion = lib.mkStateVersionOption config "seerr" {
> +      "26.05" = ''
> +        Move {file}`/var/lib/private/jellyseerr/config` to
> +        {file}`/var/lib/private/seerr`, if you have not set
> +        {option}`services.seerr.configDir`. (If you have set
> +        {option}`services.seerr.configDir`, you should also have forced
> +        {option}`systemd.services.seerr.serviceConfig.StateDirectory`, and in
> +        that case `stateVersion` does not affect your configuration.)

```suggestion
        that case no migration is necessary.)
```
(just future-proofing against more state versions)
