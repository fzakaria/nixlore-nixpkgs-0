From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos-rebuild-ng: introduce option to use `nom`
Date: Tue, 28 Jul 2026 16:36:44 +0000
Message-ID: <546382.rc3667451474@nixpkgs.nixlore.dev>
In-Reply-To: <546382.rc3667357659@nixpkgs.nixlore.dev>
References: <546382@nixpkgs.nixlore.dev> <546382.rc3667357659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546382#discussion_r3667451474
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/constants.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/constants.py
> @@ -8,3 +9,11 @@
> [...]
> +# Whether using nix-output-monitor for builds is enabled: the
> +# NIXOS_REBUILD_USE_NOM environment variable if set (empty and "0" meaning
> +# false), the build-time flag otherwise
> +USE_NOM: Final[bool] = (
> +    env not in ("", "0")
> +    if (env := os.environ.get("NIXOS_REBUILD_USE_NOM")) is not None
> +    else "@useNom@" == "true"
> +)

Just to be completely clear: keep `USE_NOM: Final[bool] = "@useNom@" == "true"` here, but in `services.py` do something like `use_nom=os.environ.get("NIXOS_REBUILD_USE_NOM", USE_NOM)` when you call the `build_nix` functions.

And yes, check for `""` and `"0"` there in `services.py` too. Probably with a helper function.
