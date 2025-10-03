From: "Necoro" <Necoro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/borgbackup: Add option `wrapper`
Date: Fri, 03 Oct 2025 09:24:52 +0000
Message-ID: <447400.rc2401344494@nixpkgs.nixlore.dev>
In-Reply-To: <447400.rc2401276653@nixpkgs.nixlore.dev>
References: <447400@nixpkgs.nixlore.dev> <447400.rc2401276653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447400#discussion_r2401344494
X-GitHub-Login: Necoro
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

There will be coming another PR for borgbackup module this weekend. Will include this there.
