From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] graphest: init at 1.8.2-unstable-2026-01-21
Date: Fri, 19 Sep 2025 15:38:51 +0000
Message-ID: <444217.rc2363342310@nixpkgs.nixlore.dev>
In-Reply-To: <444217.patch.4822857ceea4@nixpkgs.nixlore.dev>
References: <444217@nixpkgs.nixlore.dev> <444217.patch.4822857ceea4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444217#discussion_r2363342310
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/graphest/package.nix b/pkgs/by-name/gr/graphest/package.nix
> @@ -0,0 +1,169 @@
> [...]
> +  static =
> +    p:
> +    p.overrideAttrs (oldAttrs: {
> +      configureFlags = oldAttrs.configureFlags ++ [ "--enable-static" ];
> +    });
> +  # The dependencies of graphest-fftw-sys and graphest-arb-sys need to be static
> +  fftwFloatStatic = static fftwFloat;
> +  flintStatic = static flint;

```suggestion
  fftwFloatStatic = pkgsStatic.fftwFloat;
  flintStatic = pkgsStatic.flint;
```
