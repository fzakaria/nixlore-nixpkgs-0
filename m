From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/slurm: fix wrapper script variable expansion, and refactor
Date: Sat, 13 Dec 2025 14:29:56 +0000
Message-ID: <470374.rc2616338695@nixpkgs.nixlore.dev>
In-Reply-To: <470374.patch.96b408c71bf8@nixpkgs.nixlore.dev>
References: <470374@nixpkgs.nixlore.dev> <470374.patch.96b408c71bf8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470374#discussion_r2616338695
X-GitHub-Login: Aleksanaa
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

Put this in `writeShellScript` so we don't risk escaping them incorrectly
