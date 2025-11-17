From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/45] fetchDenoDeps: init
Date: Mon, 17 Nov 2025 21:59:05 +0000
Message-ID: <453904.rc2535637490@nixpkgs.nixlore.dev>
In-Reply-To: <453904.patch.8fb60294ea97@nixpkgs.nixlore.dev>
References: <453904@nixpkgs.nixlore.dev> <453904.patch.8fb60294ea97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453904#discussion_r2535637490
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/javascript.section.md b/doc/languages-frameworks/javascript.section.md
> @@ -909,6 +909,84 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    { stdenvNoCC, my-deps }:
> +    {
> +      my-deno-package = stdenvNoCC.mkDerivation {
> +        name = "<name>";
> +        src = ./path/to/project/src;
> +        buildPhase = ''
> +          # copy the deps to the required location
> +          cp -r --no-preserve=mode ${my-deps.denoDeps}/* ./

Should `shopt -s dotglob` be used to also copy the `.deno` folder?

without it I got:
```
       > error: Failed caching npm package 'optics-ts@2.4.1'
       >     0: npm package not found in cache: "optics-ts", --cached-only is specified.
```
