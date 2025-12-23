From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/slurm: add extraFlags option to slurmctld service
Date: Tue, 23 Dec 2025 13:32:53 +0000
Message-ID: <471996.rc2643202225@nixpkgs.nixlore.dev>
In-Reply-To: <471996.patch.b740fb3106c5@nixpkgs.nixlore.dev>
References: <471996@nixpkgs.nixlore.dev> <471996.patch.b740fb3106c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471996#discussion_r2643202225
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/computing/slurm/slurm.nix b/nixos/modules/services/computing/slurm/slurm.nix
> @@ -429,7 +452,16 @@ in
> [...]
>            Type = "forking";
> -          ExecStart = "${wrappedSlurm}/bin/slurmctld";
> +          ExecStart =
> +            let
> +              isLong = optionName: builtins.stringLength optionName > 1;
> +              flagFormat = optionName: {
> +                option = if isLong optionName then "--${optionName}" else "-${optionName}";
> +                sep = " ";

```suggestion
                sep = null;
```
