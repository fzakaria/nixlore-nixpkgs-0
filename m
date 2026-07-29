From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ustreamer: make available as python package
Date: Wed, 29 Jul 2026 16:16:14 +0000
Message-ID: <521619.rc3676128443@nixpkgs.nixlore.dev>
In-Reply-To: <521619.patch.69264c54f016@nixpkgs.nixlore.dev>
References: <521619@nixpkgs.nixlore.dev> <521619.patch.69264c54f016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521619#discussion_r3676128443
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/us/ustreamer/package.nix b/pkgs/by-name/us/ustreamer/package.nix
> @@ -62,7 +62,13 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -  ];
> +  ]
> +  ++ lib.optionals withPython (
> +    with python3Packages;
> +    [
> +      python
> +    ]
> +  );

```suggestion
  ++ lib.optional withPython python3Packages.python;
```
