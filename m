From: "MidAutumnMoon" <MidAutumnMoon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix: Add option to auto vacuum the Nix DB
Date: Thu, 21 Aug 2025 12:40:00 +0000
Message-ID: <435438.rc2290939310@nixpkgs.nixlore.dev>
In-Reply-To: <435438.rc2289720221@nixpkgs.nixlore.dev>
References: <435438@nixpkgs.nixlore.dev> <435438.rc2289720221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435438#discussion_r2290939310
X-GitHub-Login: MidAutumnMoon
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

I vaguely remember that paths have to be in `ExecSearchPath` for `ExecStartPre` to find the executable. But that option might conflict with nixos's `.path` option.
