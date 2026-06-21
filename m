From: "debtquity" <debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] riotx: init at 1.15.0; riot-redis: drop
Date: Sun, 21 Jun 2026 14:20:19 +0000
Message-ID: <529257.rc3448558525@nixpkgs.nixlore.dev>
In-Reply-To: <529257.patch.ecd1fc16d56b@nixpkgs.nixlore.dev>
References: <529257@nixpkgs.nixlore.dev> <529257.patch.ecd1fc16d56b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529257#discussion_r3448558525
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/riotx/package.nix b/pkgs/by-name/ri/riotx/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "riotx";
> +  version = "1.11.2";
> +
> +  src = fetchzip {
> +    # While being called 'linux-x86_64' it is still used on all platforms since
> +    # we use java provided by nixpkgs.
> +    url = "https://github.com/redis/riotx-dist/releases/download/v${finalAttrs.version}/riotx-standalone-${finalAttrs.version}-linux-x86_64.zip";

might be better to use this release artifact as template: https://github.com/redis/riotx-dist/releases/download/v1.14.1/riotx-1.14.1.zip

The `..-linux-x86_64.zip` includes platform specific `.so` objects in `lib`. Doesn't appear to be relevant in the upstream `riotx` script either.
