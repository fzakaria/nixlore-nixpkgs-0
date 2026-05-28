From: "connor-grady" <connor-grady@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/unpackerr: init module
Date: Thu, 28 May 2026 04:41:35 +0000
Message-ID: <509954.rc3315379278@nixpkgs.nixlore.dev>
In-Reply-To: <509954.patch.c87d6f2efe42@nixpkgs.nixlore.dev>
References: <509954@nixpkgs.nixlore.dev> <509954.patch.c87d6f2efe42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509954#discussion_r3315379278
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/unpackerr.nix b/nixos/modules/services/misc/unpackerr.nix
> @@ -0,0 +1,128 @@
> [...]
> +          User = cfg.user;
> +          Group = cfg.group;
> +          StateDirectory = "unpackerr";
> +          EnvironmentFile = cfg.environmentFiles;
> +          ExecStart = utils.escapeSystemdExecArgs [
> +            (getExe cfg.package)
> +            "-c"
> +            "/var/lib/unpackerr/unpackerr.conf"

extremely minor nit: I think `--config` is preferable over `-c` for legibility in a static file like this. And keeping the key and value on the same line improves legibility too
```suggestion
            "--config=/var/lib/unpackerr/unpackerr.conf"
```
