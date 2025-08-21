From: "Erethon" <Erethon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix: Add option to auto vacuum the Nix DB
Date: Thu, 21 Aug 2025 10:56:42 +0000
Message-ID: <435438.rc2290673515@nixpkgs.nixlore.dev>
In-Reply-To: <435438.rc2289720221@nixpkgs.nixlore.dev>
References: <435438@nixpkgs.nixlore.dev> <435438.rc2289720221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435438#discussion_r2290673515
X-GitHub-Login: Erethon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/nix-daemon.nix b/nixos/modules/services/system/nix-daemon.nix
> @@ -233,6 +242,9 @@ in
>          LimitNOFILE = 1048576;
>          Delegate = "yes";
>          DelegateSubgroup = "supervisor";
> +      }
> +      // lib.optionalAttrs cfg.vacuumDB {
> +        ExecStartPre = "-${lib.getBin pkgs.sqlite}/bin/sqlite3 /nix/var/nix/db/db.sqlite VACUUM";

I'm not sure that's the case, I get ```nix-daemon.service: Unable to locate `sqlite3`: No such file or directory``` on the nix-daemon service logs with this change.
