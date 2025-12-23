From: "lukaswrz" <lukaswrz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/slurm: add extraFlags option to slurmctld service
Date: Tue, 23 Dec 2025 16:11:21 +0000
Message-ID: <471996.rc2643673267@nixpkgs.nixlore.dev>
In-Reply-To: <471996.patch.b740fb3106c5@nixpkgs.nixlore.dev>
References: <471996@nixpkgs.nixlore.dev> <471996.patch.b740fb3106c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471996#discussion_r2643673267
X-GitHub-Login: lukaswrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/computing/slurm/slurm.nix b/nixos/modules/services/computing/slurm/slurm.nix
> @@ -429,7 +452,16 @@ in
> [...]
> +              isLong = optionName: builtins.stringLength optionName > 1;
> +              flagFormat = optionName: {
> +                option = if isLong optionName then "--${optionName}" else "-${optionName}";
> +                sep = " ";
> +                explicitBool = false;
> +              };
> +            in
> +            "${wrappedSlurm}/bin/slurmctld ${lib.cli.toCommandLineShell flagFormat cfg.server.flags}";

`toCommandLineShell` is incorrect here. For `ExecStart`, you should combine `toCommandLine` (or `toCommandLineGNU`) with `utils.escapeSystemdExecArgs`.
