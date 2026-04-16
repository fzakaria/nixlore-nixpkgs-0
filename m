From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/unpackerr: init module
Date: Thu, 16 Apr 2026 13:56:35 +0000
Message-ID: <509954.rc3093716084@nixpkgs.nixlore.dev>
In-Reply-To: <509954.rc3092427587@nixpkgs.nixlore.dev>
References: <509954@nixpkgs.nixlore.dev> <509954.rc3092427587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509954#discussion_r3093716084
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

> Upstream refers to the config file as unpackerr.conf, though .toml is more representative. Which should I pick?

No strong feelings either way.

> Also should I make the config file path configurable or let it be only generated?

I see no reason to do that (making it configurable).
