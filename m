From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/build-support/node/build-npm-package: enable structuredAttrs
Date: Tue, 03 Feb 2026 11:23:51 +0000
Message-ID: <471597.rc2758590095@nixpkgs.nixlore.dev>
In-Reply-To: <471597.rc2669823229@nixpkgs.nixlore.dev>
References: <471597@nixpkgs.nixlore.dev> <471597.rc2669823229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471597#discussion_r2758590095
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

Ran into a different error: `outputHash` is used as an environment variable as well when the executable is invoked via `fetchNpmDeps` (along with more commonly used variables such as `SSL_CERT_FILE`). It doesn't seem particularly clean to pass it as an argument into `get_url`.
