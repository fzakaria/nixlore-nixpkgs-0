From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/build-support/node/build-npm-package: enable structuredAttrs
Date: Wed, 28 Jan 2026 22:22:33 +0000
Message-ID: <471597.rc2738864489@nixpkgs.nixlore.dev>
In-Reply-To: <471597.rc2669823229@nixpkgs.nixlore.dev>
References: <471597@nixpkgs.nixlore.dev> <471597.rc2669823229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471597#discussion_r2738864489
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/build-npm-package/hooks/npm-config-hook.sh b/pkgs/build-support/node/build-npm-package/hooks/npm-config-hook.sh
> @@ -6,6 +6,9 @@ npmConfigHook() {
>      # Use npm patches in the nodejs package
>      export NIX_NODEJS_BUILDNPMPACKAGE=1
>      export prefetchNpmDeps="@prefetchNpmDeps@"
> +    # Make npmDeps available as an environment variable to @prefetchNpmDeps@
> +    # when __structuredAttrs is enabled
> +    export npmDeps

Ok, I made an attempt at option 3 - first time fighting the borrow checker and such, so I assume the code can be cleaned up (suggestions welcome). Also, if we drop the use of `npmDeps` as an environment variable in the Rust code entirely, that would of course also simplify things.
