From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/borgbackup: Add option `wrapper`
Date: Tue, 30 Sep 2025 19:29:45 +0000
Message-ID: <447400.rc2392626175@nixpkgs.nixlore.dev>
In-Reply-To: <447400.patch.ecb103a306a2@nixpkgs.nixlore.dev>
References: <447400@nixpkgs.nixlore.dev> <447400.patch.ecb103a306a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447400#discussion_r2392626175
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/borgbackup.nix b/nixos/modules/services/backup/borgbackup.nix
> @@ -488,6 +489,15 @@ in
> [...]
>  
> +            wrapper = lib.mkOption {
> +              type = lib.types.nullOr lib.types.str;
> +              description = ''
> +                Name of the wrapper that is installed into {env}`PATH`.
> +                Set to `null` or `""` to disable it altogether.
> +              '';
> +              default = "borg-job-${name}";

This needs a defaultText:
```suggestion
              default = "borg-job-${name}";
              defaultText = "borg-job-<name>";
```
