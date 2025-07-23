From: "limwa" <limwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jdk{8,11,17,23,24}: always enable __structuredAttrs; cleanup
Date: Wed, 23 Jul 2025 13:27:32 +0000
Message-ID: <425773.rc2225617496@nixpkgs.nixlore.dev>
In-Reply-To: <425773.patch.1bc0ebeb6708@nixpkgs.nixlore.dev>
References: <425773@nixpkgs.nixlore.dev> <425773.patch.1bc0ebeb6708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425773#discussion_r2225617496
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/openjdk/generic.nix b/pkgs/development/compilers/openjdk/generic.nix
> @@ -283,49 +280,35 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +      lcms2
> +    ]
>      ++ lib.optionals (!headless && enableGtk) [
>        (if atLeast11 then gtk3 else gtk2)
>        glib
>      ];
>  
> -  propagatedBuildInputs = lib.optionals (!atLeast11) [ setJavaClassPath ];

It appears `setJavaClassPath` is also propagated for jdk8, although it is done in the `installPhase`
