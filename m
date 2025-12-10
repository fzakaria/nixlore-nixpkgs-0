From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix: Add option to auto vacuum the Nix DB
Date: Wed, 10 Dec 2025 14:22:08 +0000
Message-ID: <435438.rc2606863211@nixpkgs.nixlore.dev>
In-Reply-To: <435438.patch.6ac37e1994aa@nixpkgs.nixlore.dev>
References: <435438@nixpkgs.nixlore.dev> <435438.patch.6ac37e1994aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435438#discussion_r2606863211
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/nix-daemon.nix b/nixos/modules/services/system/nix-daemon.nix
> @@ -165,6 +165,14 @@ in
> [...]
>        };
>  
> +      vacuumDB = lib.mkOption {
> +        type = lib.types.bool;
> +        default = false;
> +        description = ''
> +          Vacuum /nix/var/nix/db/db.sqlite before starting the Nix daemon.
> +        '';

We may want some extra information so users can get an idea what they're signing up for:

```suggestion
          This allows reclaiming space after garbage-collecting a large number of store paths, which may be useful on build machines.
          The time it takes scales with the total number of valid store paths in the Nix store.
        '';
```

Not sure about the phrasing though. Maybe we should even add that this is not something one typically needs or wants for regular use cases such as a desktop.
