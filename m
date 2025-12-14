From: "CHN-beta" <CHN-beta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/slurm: fix wrapper script variable expansion, and refactor
Date: Sun, 14 Dec 2025 03:06:08 +0000
Message-ID: <470374.rc2616675352@nixpkgs.nixlore.dev>
In-Reply-To: <470374.rc2616338695@nixpkgs.nixlore.dev>
References: <470374@nixpkgs.nixlore.dev> <470374.rc2616338695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470374#discussion_r2616675352
X-GitHub-Login: CHN-beta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/computing/slurm/slurm.nix b/nixos/modules/services/computing/slurm/slurm.nix
> @@ -336,31 +336,27 @@ in
> [...]
> +          cat > "$wrappername" <<EOT
> +        #!/bin/sh
> +        if [ -z "\$SLURM_CONF" ]
> +        then
> +          SLURM_CONF="${cfg.etcSlurm}/slurm.conf" "$EXE" "\$@"
> +        else
> +          "$EXE" "\$0"
> +        fi

> Put this in `writeShellScript` so we don't risk escaping them incorrectly

The Slurm package contains several binaries under `$out/bin`. If we use `writeShellScript`, we should enumerate them at eval time, but I am concerned that the binaries will be different between different overrides and between different versions. To provide better compatability, I think it is better to keep the old style.
