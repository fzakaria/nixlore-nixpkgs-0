From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] checkPhaseThreadLimitHook: rename from openmpCheckPhaseHook, set more thread env vars
Date: Thu, 09 Jul 2026 22:12:07 +0000
Message-ID: <539853.rc3555136746@nixpkgs.nixlore.dev>
In-Reply-To: <539853.patch.b96ed4d6020e@nixpkgs.nixlore.dev>
References: <539853@nixpkgs.nixlore.dev> <539853.patch.b96ed4d6020e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539853#discussion_r3555136746
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mk/mkl/package.nix b/pkgs/by-name/mk/mkl/package.nix
> @@ -8,6 +8,11 @@
>    _7zz,
>    cctools,
>    validatePkgConfig,
> +  # sets MKL_NUM_THREADS for packages
> +  # invoking mkl during checkPhase/installCheckPhase to
> +  # avoid overloading builders with excessive parallelism
> +  # See also: https://www.intel.com/content/www/us/en/docs/onemkl/developer-guide-linux/2023-0/mkl-domain-num-threads.html

Similarly here - a link to the mkl specific variables is already available in the hook's documentation.
