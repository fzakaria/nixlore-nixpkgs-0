From: "ibizaman" <ibizaman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Contracts for file backups
Date: Fri, 12 Jun 2026 22:45:27 +0000
Message-ID: <522054.rc3406609290@nixpkgs.nixlore.dev>
In-Reply-To: <522054.rc3374587854@nixpkgs.nixlore.dev>
References: <522054@nixpkgs.nixlore.dev> <522054.rc3374587854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522054#discussion_r3406609290
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/borgbackup.nix b/nixos/modules/services/backup/borgbackup.nix
> @@ -830,6 +887,79 @@ in
> [...]
> +                        description = ''
> +                          As which user the backup should run.
> +                        '';
> +                        type = lib.types.str;
> +                        example = "vaultwarden";
> +                      };
> +
> +                      sourceDirectories = lib.mkOption {

That's fair. Currently, it's all opt-in anyway so it matches your expectations. I was a bit extrapolating there.

Also, since the contract option is just one more option in the restic service, you can still access [all existing restic options](https://search.nixos.org/options?channel=unstable&query=services.restic.backups) and set retention per service this way:

```nix
{
  services.restic.backups."home-assistant" = {
    // Here goes "normal" Restic options
    initialize = true;
    repository = "/opt/restic-repos/${name}";
    passwordFile = "${pkgs.writeText "password" "restic-${name}-password"}";

    pruneOpts = [
      "--keep-daily 7"
      "--keep-weekly 5"
      "--keep-monthly 12"
      "--keep-yearly 75"
    ];

    // Contract option
    fileBackupContract.input = config.services.home-assistant.fileBackupContract.input;
  };
}
```
