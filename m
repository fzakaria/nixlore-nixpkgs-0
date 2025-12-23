From: "9999years" <9999years@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3.pkgs.beets: allow to override passthru
Date: Tue, 23 Dec 2025 19:34:59 +0000
Message-ID: <467091.rc2644109125@nixpkgs.nixlore.dev>
In-Reply-To: <467091.patch.23b24be9a4f9@nixpkgs.nixlore.dev>
References: <467091@nixpkgs.nixlore.dev> <467091.patch.23b24be9a4f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467091#discussion_r2644109125
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/beets/default.nix b/pkgs/development/python-modules/beets/default.nix
> @@ -106,7 +106,14 @@
> [...]
>  }:
>  
> -buildPythonPackage rec {
> +let
> +  # Avoid using `rec`, so that using e.g `passthru` or any other attributes
> +  # defined inside, will have to be done via the beets argument, which can be
> +  # overriden. Until `finalAttrs` support reaches `buildPythonPackage`, there
> +  # is no way to avoid this.

```suggestion
  # overriden. Until `finalAttrs` support reaches `buildPythonPackage`, there
  # is no way to avoid this.
  #
  # See: https://github.com/NixOS/nixpkgs/issues/258246
```

Nice to have a link to the relevant issue here.
