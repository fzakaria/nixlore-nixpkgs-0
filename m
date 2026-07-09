From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] checkPhaseThreadLimitHook: rename from openmpCheckPhaseHook, set more thread env vars
Date: Thu, 09 Jul 2026 22:13:40 +0000
Message-ID: <539853.rc3555144737@nixpkgs.nixlore.dev>
In-Reply-To: <539853.patch.b96ed4d6020e@nixpkgs.nixlore.dev>
References: <539853@nixpkgs.nixlore.dev> <539853.patch.b96ed4d6020e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539853#discussion_r3555144737
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/numexpr/default.nix b/pkgs/development/python-modules/numexpr/default.nix
> @@ -5,6 +5,11 @@
>    numpy,
>    pytestCheckHook,
>    setuptools,
> +  # sets NUMEXPR_NUM_THREADS and OMP_NUM_THREADS for packages
> +  # invoking numexpr during checkPhase/installCheckPhase to
> +  # avoid overloading builders with excessive parallelism
> +  # See also: https://numexpr.readthedocs.io/en/latest/user_guide.html#threadpool-configuration
> +  checkPhaseThreadLimitHook,

And here too...
