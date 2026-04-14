From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/restic: allow passing global flags to the restic binary
Date: Tue, 14 Apr 2026 12:29:28 +0000
Message-ID: <453881.rc3079425927@nixpkgs.nixlore.dev>
In-Reply-To: <453881.patch.bfbd2165440c@nixpkgs.nixlore.dev>
References: <453881@nixpkgs.nixlore.dev> <453881.patch.bfbd2165440c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453881#discussion_r3079425927
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/restic.nix b/nixos/modules/services/backup/restic.nix
> @@ -387,18 +399,31 @@ in
> [...]
> +      lib.mapAttrsToList (
> +        name: backup:
> +        if builtins.length backup.extraOptions > 0 then
> +          [
> +            "services.restic.backups.${name}: the extraOptions option is deprecated. Pass extended options as arguments to --option in extraOpts instead."
> +          ]
> +        else
> +          [ ]

```suggestion
        lib.optional (builtins.length backup.extraOptions > 0)
          "services.restic.backups.${name}: the extraOptions option is deprecated. Pass extended options as arguments to --option in extraOpts instead."
```
