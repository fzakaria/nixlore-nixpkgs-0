From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] knot-resolver_6: various fixes and improvements (see individual commits)
Date: Mon, 08 Dec 2025 01:36:31 +0000
Message-ID: <468844.rc2596802325@nixpkgs.nixlore.dev>
In-Reply-To: <468844.patch.4619234604ec@nixpkgs.nixlore.dev>
References: <468844@nixpkgs.nixlore.dev> <468844.patch.4619234604ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468844#discussion_r2596802325
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kn/knot-resolver-manager_6/package.nix b/pkgs/by-name/kn/knot-resolver-manager_6/package.nix
> @@ -19,8 +22,9 @@ python3Packages.buildPythonPackage {
>    # Propagate meson config from the C part to the python part.
>    # But the install-time etc differs from a sensible run-time etc.
>    postPatch = ''
> -    substitute '${knot-resolver_6.config_py}'/knot_resolver/constants.py ./python/knot_resolver/constants.py \
> -      --replace-fail '${knot-resolver_6.out}/etc' '/etc'
> +    substitute '${knot-resolver.unwrapped.config_py}'/knot_resolver/constants.py ./python/knot_resolver/constants.py \
> +      --replace-fail '${knot-resolver.unwrapped.out}/etc' '/etc' \
> +      --replace-fail '${knot-resolver.unwrapped.out}/sbin' '${knot-resolver}/bin'

Without replacing this sbin path here, knot-resolver-manager would start up the unwrapped kresd and it would fail to find the lua libraries like cqueue.
