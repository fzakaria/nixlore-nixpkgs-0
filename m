From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix: Add option to auto vacuum the Nix DB
Date: Thu, 21 Aug 2025 02:39:26 +0000
Message-ID: <435438.rc2289720221@nixpkgs.nixlore.dev>
In-Reply-To: <435438.patch.6ac37e1994aa@nixpkgs.nixlore.dev>
References: <435438@nixpkgs.nixlore.dev> <435438.patch.6ac37e1994aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435438#discussion_r2289720221
X-GitHub-Login: getchoo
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

```suggestion
        ExecStartPre = "-sqlite3 /nix/var/nix/db/db.sqlite VACUUM";
```

`sqlite` is already in the services PATH, so we don't need to refer to its exact path
