From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] galculator: fix build with C23
Date: Thu, 09 Apr 2026 01:54:19 +0000
Message-ID: <508071.c4210931761@nixpkgs.nixlore.dev>
In-Reply-To: <508071@nixpkgs.nixlore.dev>
References: <508071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508071#issuecomment-4210931761
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is a rather large patch to inline. Why not use fetchDebianPatches?
> ```patch
> diff --git a/pkgs/by-name/ga/galculator/package.nix b/pkgs/by-name/ga/galculator/package.nix
> index e7068f831c8c..89286e2e7a50 100644
> --- a/pkgs/by-name/ga/galculator/package.nix
> +++ b/pkgs/by-name/ga/galculator/package.nix
> @@ -3,6 +3,7 @@
>    autoreconfHook,
>    fetchFromGitHub,
>    fetchpatch2,
> +  fetchDebianPatch,
>    flex,
>    gtk3,
>    intltool,
> @@ -29,6 +30,12 @@ stdenv.mkDerivation (finalAttrs: {
>        url = "https://github.com/galculator/galculator/commit/501a9e3feeb2e56889c0ff98ab6d0ab20348ccd6.patch";
>        hash = "sha256-qVJHcfJTtl0hK8pzSp6MjhYAh1NbIIWr3rBDodIYBvk=";
>      })
> +    (fetchDebianPatch {
> +      inherit (finalAttrs) pname version;
> +      patch = "0002-Declare-function-parameters-as-required-by-C23.patch";
> +      debianRevision = "2.1";
> +      hash = "sha256-kwRYYNOo3Z2SjFQzR6Mo+qBgW3LQfhxdE6mMpLGoE44=";
> +    })
>      ./gettext-0.25.patch
>    ];
> ```

I didn't know that was a thing, thanks. Will change to that when I get the chance.
