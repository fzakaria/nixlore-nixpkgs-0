From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ds-store: fix build
Date: Fri, 20 Mar 2026 10:31:37 +0000
Message-ID: <501479.rc2965024317@nixpkgs.nixlore.dev>
In-Reply-To: <501479.patch.e153efbb3cba@nixpkgs.nixlore.dev>
References: <501479@nixpkgs.nixlore.dev> <501479.patch.e153efbb3cba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501479#discussion_r2965024317
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ds-store/default.nix b/pkgs/development/python-modules/ds-store/default.nix
> @@ -19,6 +19,11 @@ buildPythonPackage rec {
> [...]
> +  postPatch = ''
> +    substituteInPlace pyproject.toml \
> +      --replace-fail "setuptools==80.9.0" "setuptools"
> +  '';
> +
>    nativeBuildInputs = [ setuptools ];
>  
>    propagatedBuildInputs = [ mac-alias ];

```suggestion
build-system = [ setuptools ];

dependencies = [ mac-alias ];
```

I know those two things are not in the scope of your original change, but since you're fixing it, let's just fix those 2 nits there as well.
