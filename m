From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/borgbackup: Add option `wrapper`
Date: Fri, 03 Oct 2025 08:57:48 +0000
Message-ID: <447400.rc2401276653@nixpkgs.nixlore.dev>
In-Reply-To: <447400.patch.ecb103a306a2@nixpkgs.nixlore.dev>
References: <447400@nixpkgs.nixlore.dev> <447400.patch.ecb103a306a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447400#discussion_r2401276653
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/borgbackup.nix b/nixos/modules/services/backup/borgbackup.nix
> @@ -898,7 +909,7 @@ in
>        environment.systemPackages = [
>          config.services.borgbackup.package
>        ]
> -      ++ (lib.mapAttrsToList mkBorgWrapper jobs);
> +      ++ (lib.flatten (lib.mapAttrsToList mkBorgWrapper jobs));

```suggestion
      ++ lib.flatten (lib.mapAttrsToList mkBorgWrapper jobs);
