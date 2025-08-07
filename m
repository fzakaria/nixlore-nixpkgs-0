From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/README: Document commit prefixes & automatic CI builds
Date: Thu, 07 Aug 2025 12:46:17 +0000
Message-ID: <431688.rc2260212982@nixpkgs.nixlore.dev>
In-Reply-To: <431688.rc2259786634@nixpkgs.nixlore.dev>
References: <431688@nixpkgs.nixlore.dev> <431688.rc2259786634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431688#discussion_r2260212982
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/README.md b/pkgs/README.md
> @@ -187,6 +187,29 @@ To add a package to Nixpkgs:
>  
>  (using "→" instead of "->" is also accepted)
>  
> +Using the `(pkg-name):` prefix is important beyond convensions - for automatic builds by CI, which is building all packages appearing in the commits' prefixes.
> +Sometimes packages are not part of the top level attribute set of packages, as in e.g the Python ecosystem.
> +These packages however are still directly built by Hydra, using the nix function `recurseIntoAttrs`, instructing it to do build these packages.
> +As an example `python3.pkgs` is aliased to `python3Packages`, but only the latter is 'recursed' into by Hydra.

Thanks @pbsds for commenting. I sort of figured that out, but it's nice to link that issue too. The questions making this review conversation still open, are: What is the parameter that dictates if ofborg will build an attribute or not? Is it whether they are recursed to or not and `python3Packages` is an exception hard-coded in ofborg's code? Or is it due to something more subtle the way we define these attribute sets in `all-packages.nix`?
