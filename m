From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-server: 4.91.1 -> 4.115.0
Date: Sat, 07 Mar 2026 21:49:09 +0000
Message-ID: <486785.rc2900637174@nixpkgs.nixlore.dev>
In-Reply-To: <486785.patch.ac72964e813c@nixpkgs.nixlore.dev>
References: <486785@nixpkgs.nixlore.dev> <486785.patch.ac72964e813c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486785#discussion_r2900637174
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/code-server/package.nix b/pkgs/by-name/co/code-server/package.nix
> @@ -165,35 +155,57 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    PLAYWRIGHT_SKIP_BROWSER_DOWNLOAD = "1";
> +    ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
> +    NIX_NODEJS_BUILDNPMPACKAGE = "1";
> +    npm_config_nodedir = nodejs;
> +    npm_config_node_gyp = "${node-gyp}/lib/node_modules/node-gyp/bin/node-gyp.js";
> +    npm_config_offline = true;
> +    npm_config_progress = false;
> +    prefetchNpmDeps = "${prefetch-npm-deps}/bin/prefetch-npm-deps";

```suggestion
```
Please put that into nativeBuildInputs instead
