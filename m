From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] checkPhaseThreadLimitHook: rename from openmpCheckPhaseHook, set more thread env vars
Date: Thu, 09 Jul 2026 22:10:36 +0000
Message-ID: <539853.rc3555129399@nixpkgs.nixlore.dev>
In-Reply-To: <539853.patch.b96ed4d6020e@nixpkgs.nixlore.dev>
References: <539853@nixpkgs.nixlore.dev> <539853.patch.b96ed4d6020e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539853#discussion_r3555129399
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/blis/package.nix b/pkgs/by-name/bl/blis/package.nix
> @@ -5,6 +5,12 @@
>    perl,
>    python3,
>  
> +  # sets BLIS_NUM_THREADS and OMP_NUM_THREADS for packages
> +  # invoking blis during checkPhase/installCheckPhase to
> +  # avoid overloading builders with excessive parallelism
> +  # See also: https://github.com/flame/blis/blob/b8b75b4e19459f5d618b57aa814ca38b1d82eb82/docs/Multithreading.md#specifying-multithreading

Maybe only a link will suffice here, as the hook is already well documented if one wishes to look it up.
