From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] pkgs/top-level/metrics.nix: tidy, speed up, and document what's happening in this file
Date: Sun, 14 Sep 2025 10:48:10 +0000
Message-ID: <442477.rc2347251007@nixpkgs.nixlore.dev>
In-Reply-To: <442477.patch.79feab6cff53@nixpkgs.nixlore.dev>
References: <442477@nixpkgs.nixlore.dev> <442477.patch.79feab6cff53@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442477#discussion_r2347251007
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/metrics.nix b/pkgs/top-level/metrics.nix
> @@ -88,11 +83,11 @@ stdenvNoCC.mkDerivation {
> [...]
>      # It's slightly unclear which of the set to track: qaCount, qaCountDrv, qaCountBroken.
> -    num="$(nix-env --option eval-system "$evalSystem" -f "$nixpkgs" -qa | wc -l)"
> +    num="$(wc -l < nix-env.qa.out)"
>      echo "nix-env.qaCount $num" >> $out/nix-support/hydra-metrics
> -    qaCountDrv="$(nix-env --option eval-system "$evalSystem" -f "$nixpkgs" -qa --drv-path | wc -l)"
> -    num="$((num - $qaCountDrv))"
> -    echo "nix-env.qaCountBroken $num" >> $out/nix-support/hydra-metrics
> +    qaCountDrv="$(wc -l < nix-env.qaDrv.out)"

I'm confused why this works - isn't `nix-env.qaDrv.out` in json? That means a simple `wc -l` should be wrong?
