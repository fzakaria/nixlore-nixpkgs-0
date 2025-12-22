From: "CHN-beta" <CHN-beta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/slurm: add extraFlags option to slurmctld service
Date: Mon, 22 Dec 2025 12:42:30 +0000
Message-ID: <471996.rc2639765237@nixpkgs.nixlore.dev>
In-Reply-To: <471996.rc2639182664@nixpkgs.nixlore.dev>
References: <471996@nixpkgs.nixlore.dev> <471996.rc2639182664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471996#discussion_r2639765237
X-GitHub-Login: CHN-beta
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

> Have you tested if slurm accepts options with arguments?

No, I just tested `-i` .

> I'm not very sure why lib.cli.toCommandLineShell is designed like this.

Maybe `toCommandLineShell` assumes an argument is passed together with the option in a single commandline argument (e.g., `--L=somelog.txt`), instead of two arguments.

Perhaps it is better to leave the option as a single string (e.g., `types.str`), and notify the user to handle special characters manually?
