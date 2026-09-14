From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] weblate: 2026.6.1 -> 2026.9
Date: Mon, 14 Sep 2026 20:50:32 +0000
Message-ID: <540351.rc4009471342@nixpkgs.nixlore.dev>
In-Reply-To: <540351.patch.d1d238c52f5c@nixpkgs.nixlore.dev>
References: <540351@nixpkgs.nixlore.dev> <540351.patch.d1d238c52f5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540351#discussion_r4009471342
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-filter/default.nix b/pkgs/development/python-modules/django-filter/default.nix
> @@ -29,19 +29,21 @@ buildPythonPackage rec {
> [...]
>  
> +  optional-dependencies.drf = [ djangorestframework ];
> +
>    meta = {
>      description = "Reusable Django application for allowing users to filter querysets dynamically";
>      homepage = "https://github.com/carltongibson/django-filter";
> -    changelog = "https://github.com/carltongibson/django-filter/blob/${version}/CHANGES.rst";
> +    changelog = "https://github.com/carltongibson/django-filter/blob/${finalAttrs.version}/CHANGES.rst";

I'd prefer
```suggestion
    changelog = "https://github.com/carltongibson/django-filter/blob/${finalAttrs.src.tag}/CHANGES.rst";
```
