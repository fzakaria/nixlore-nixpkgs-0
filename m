From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/unpackerr: init module
Date: Thu, 16 Apr 2026 10:13:53 +0000
Message-ID: <509954.rc3092427587@nixpkgs.nixlore.dev>
In-Reply-To: <509954.patch.c87d6f2efe42@nixpkgs.nixlore.dev>
References: <509954@nixpkgs.nixlore.dev> <509954.patch.c87d6f2efe42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509954#discussion_r3092427587
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/unpackerr.nix b/nixos/modules/services/misc/unpackerr.nix
> @@ -0,0 +1,144 @@
> [...]
> +        Group = cfg.group;
> +        StateDirectory = "unpackerr";
> +        LogsDirectory = "unpackerr";
> +        ExecStart = utils.escapeSystemdExecArgs [
> +          (getExe cfg.package)
> +          "-c"
> +          configFile
> +        ];

Small nit: IMO it's better to store the configuration file in `/var/lib/unpackerr.toml`, and use a restart trigger on the service.
