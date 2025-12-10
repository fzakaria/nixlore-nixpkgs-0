From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix: Add option to auto vacuum the Nix DB
Date: Wed, 10 Dec 2025 12:52:27 +0000
Message-ID: <435438.rc2606550671@nixpkgs.nixlore.dev>
In-Reply-To: <435438.rc2289720221@nixpkgs.nixlore.dev>
References: <435438@nixpkgs.nixlore.dev> <435438.rc2289720221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435438#discussion_r2606550671
X-GitHub-Login: fricklerhandwerk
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
        ExecStartPre = "-${lib.getExe pkgs.sqlite} /nix/var/nix/db/db.sqlite VACUUM";
```

I would also liked to have the path set as close as possible to what Nix does and how it's configured in Nixpkgs and NixOS, because just hard-coding it will be a footgun especially for those "weird" setups. But that's [such an incredible rabbit hole](https://github.com/NixOS/nix/issues/7771#issuecomment-3637066328)... Once you have what defaults to `/nix/var/nix`, [`/db/`](https://github.com/NixOS/nix/blob/7448aedd74e28174bfa33aad0d148c0070c86dfb/src/libstore/local-store.cc#L122) and [`db.sqlite`](https://github.com/NixOS/nix/blob/7448aedd74e28174bfa33aad0d148c0070c86dfb/src/libstore/local-store.cc#L501) are constant. But it would require carefully rearranging quite a few things to set it transparently.
