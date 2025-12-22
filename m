From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/slurm: add extraFlags option to slurmctld service
Date: Mon, 22 Dec 2025 09:12:03 +0000
Message-ID: <471996.rc2639182664@nixpkgs.nixlore.dev>
In-Reply-To: <471996.patch.b740fb3106c5@nixpkgs.nixlore.dev>
References: <471996@nixpkgs.nixlore.dev> <471996.patch.b740fb3106c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471996#discussion_r2639182664
X-GitHub-Login: Aleksanaa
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

Have you tested if slurm accepts options with arguments?

I built a simplified example:

```
nix-repl> flagFormat = o: { option = "--${o}"; sep = " "; explicitBool = false; }

nix-repl> lib.cli.toCommandLineShell flagFormat { a = "1"; b = "2"; c = "true"; }
"'--a 1' '--b 2' '--c true'"

nix-repl> lib.cli.toCommandLineShell flagFormat { L = "var/log/file with space.log"; }
"'--L var/log/file with space.log'"
```

Noting that every pair of option is enclosed with single quotes. I'm not very sure why `lib.cli.toCommandLineShell` is designed like this.
