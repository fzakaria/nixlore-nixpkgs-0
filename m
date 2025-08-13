From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/README: Document commit prefixes & automatic CI builds
Date: Wed, 13 Aug 2025 19:27:25 +0000
Message-ID: <431688.rc2274409327@nixpkgs.nixlore.dev>
In-Reply-To: <431688.rc2259786634@nixpkgs.nixlore.dev>
References: <431688@nixpkgs.nixlore.dev> <431688.rc2259786634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431688#discussion_r2274409327
X-GitHub-Login: wolfgangwalther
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

The python docs seem to give outdated advice on this `python3Packages` thing:

https://github.com/NixOS/nixpkgs/blob/daa2ab89aff8363e0903fa7eeb901885bd9c9eda/doc/languages-frameworks/python.section.md?plain=1#L2127-L2131

I guess we should update these, too.
