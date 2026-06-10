From: "spacefrogg" <spacefrogg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] factor: deploy script reports its path (fixes 0.101 compat) + setting 0.101 as the default
Date: Wed, 10 Jun 2026 20:48:18 +0000
Message-ID: <527945.rc3391415389@nixpkgs.nixlore.dev>
In-Reply-To: <527945.patch.dde6eefd58cc@nixpkgs.nixlore.dev>
References: <527945@nixpkgs.nixlore.dev> <527945.patch.dde6eefd58cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527945#discussion_r3391415389
X-GitHub-Login: spacefrogg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/factor-lang/mk-factor-application.nix b/pkgs/development/compilers/factor-lang/mk-factor-application.nix
> @@ -91,44 +108,47 @@ in
> [...]
>          mkdir -p "$out/lib/factor" "$TMPDIR/.cache"
>          export XDG_CACHE_HOME="$TMPDIR/.cache"
>  
> -        factor "${deployScript}" "./$vocabName" "$out/lib/factor"
> -        cp "$TMPDIR/factor-temp"/*.image "$out/lib/factor/$vocabBaseName"
> +        deploy_output=$(mktemp --suffix="output")
> +        factor "${deployScript}" "./$vocabName" "$out/lib/factor" | tee "$deploy_output"
> +        deploy_path=$(tail -n1 "$deploy_output")

This relies on the deploy script not *also* writing to stderr, which could mix up the order of lines. Could you not write the output path to a file and use that?
