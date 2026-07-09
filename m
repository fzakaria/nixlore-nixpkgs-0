From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] checkPhaseThreadLimitHook: rename from openmpCheckPhaseHook, set more thread env vars
Date: Thu, 09 Jul 2026 22:34:45 +0000
Message-ID: <539853.rc3555235198@nixpkgs.nixlore.dev>
In-Reply-To: <539853.rc3555129399@nixpkgs.nixlore.dev>
References: <539853@nixpkgs.nixlore.dev> <539853.rc3555129399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539853#discussion_r3555235198
X-GitHub-Login: GrimmTheShrimp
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

I figured i'd be very explicit after the complaints i got in e.g. https://github.com/NixOS/nixpkgs/pull/535725#issuecomment-4816000076. I don't quite see the value of adding the link and then not documenting for which env vars the hook is relevant - these links do exist in `doc/` too, going from env var to link is trivial either via doc or search engine.

Where the comment goes (either at the site of propagation or at the top) is semantics. I started with `openblas` which is very verbose at the top (not so much in the rest of the build recipe) and just did the same. Marking the env vars for which the hook in a specific package is relevant is a good idea, in case upstream ever changes their env var name for example. I would want people performing the updates to these packages (which likely won't be me) to be aware of the consideration done here.

Our documentation says:

> Ensure any special packaging choices and required context are documented

Imo this is a special packaging choice and I would rather not drop this entirely. I am willing to hear suggestions for a shorter version, but couldn't come up with much better containing link, specific env vars, and reason.
