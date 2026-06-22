From: "kmein" <kmein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nspawn-container: add `virtualisation.writableStore`
Date: Mon, 22 Jun 2026 17:14:46 +0000
Message-ID: <528685.rc3454123955@nixpkgs.nixlore.dev>
In-Reply-To: <528685.patch.66dfa020d323@nixpkgs.nixlore.dev>
References: <528685@nixpkgs.nixlore.dev> <528685.patch.66dfa020d323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528685#discussion_r3454123955
X-GitHub-Login: kmein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/nspawn-container/default.nix b/nixos/modules/virtualisation/nspawn-container/default.nix
> @@ -146,9 +167,55 @@ in
>            init = "${config.system.build.toplevel}/init";
>            cmdline-json = builtins.toJSON cfg.cmdline;
>          };
> +
> +        # store paths to stage, prevents hitting kernel namespaces' mount limit
> +        # (`ENOSPC` error `move_mount() failed: No space left on device`) --
> +        # if insufficient, set `fs.mount-max`.

is the `if insufficient` line needed?
