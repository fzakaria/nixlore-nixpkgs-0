From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azimuth: 1.0.3 -> 1.0.4
Date: Mon, 06 Jul 2026 10:08:08 +0000
Message-ID: <525664.rc3528004127@nixpkgs.nixlore.dev>
In-Reply-To: <525664.patch.8d0855c02d95@nixpkgs.nixlore.dev>
References: <525664@nixpkgs.nixlore.dev> <525664.patch.8d0855c02d95@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525664#discussion_r3528004127
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/az/azimuth/package.nix b/pkgs/by-name/az/azimuth/package.nix
> @@ -3,44 +3,51 @@
> [...]
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-N5Ahetw/zOXDrEiR1umQNF6i3yeawavoLceiU+xD//g=";
>    };
>  
> -  nativeBuildInputs = [ which ];
> +  postPatch = ''
> +    substituteInPlace Makefile --replace-fail "-Werror" ""
> +  '';

I'd prefer keeping the old explicit no-error over just disabling werror:
```suggestion
env.NIX_CFLAGS_COMPILE = toString [ "-Wno-error=maybe-uninitialized" ];
```
Yes, this will break more often, but it is more explicit about what is actually going on.
