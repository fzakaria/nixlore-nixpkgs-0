From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] pkgs/top-level/metrics.nix: tidy, speed up, and document what's happening in this file
Date: Sun, 14 Sep 2025 10:50:21 +0000
Message-ID: <442477.rc2347251769@nixpkgs.nixlore.dev>
In-Reply-To: <442477.patch.79feab6cff53@nixpkgs.nixlore.dev>
References: <442477@nixpkgs.nixlore.dev> <442477.patch.79feab6cff53@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442477#discussion_r2347251769
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/metrics.nix b/pkgs/top-level/metrics.nix
> @@ -83,15 +91,18 @@ stdenvNoCC.mkDerivation {
>      run nix-env.qaDrv nix-env --option eval-system "$evalSystem" -f "$nixpkgs" -qa --drv-path --meta --json
> 
>      # It's slightly unclear which of the set to track: qaCount, qaCountDrv, qaCountBroken.
> -    num="$(wc -l < nix-env.qa.out)"
> +    num="$(wc -l < $raw/nix-env.qa/output)"
>      echo "nix-env.qaCount $num" >> $out/nix-support/hydra-metrics
> -    qaCountDrv="$(wc -l < nix-env.qaDrv.out)"
> +    qaCountDrv="$(jq -r 'reduce .[].drvPath as $d (0; .+1)' $raw/nix-env.qaDrv/output)"

Aha, this seems to be fixed in the next commit or so. I guess this should be done earlier, see my other comment.
