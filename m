From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/build-support/node/build-npm-package: enable structuredAttrs
Date: Sat, 07 Feb 2026 14:10:34 +0000
Message-ID: <471597.rc2777595278@nixpkgs.nixlore.dev>
In-Reply-To: <471597.rc2669823229@nixpkgs.nixlore.dev>
References: <471597@nixpkgs.nixlore.dev> <471597.rc2669823229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471597#discussion_r2777595278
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

Related: https://github.com/NixOS/nixpkgs/pull/487974
