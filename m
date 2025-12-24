From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/45] fetchDenoDeps: init
Date: Wed, 24 Dec 2025 01:25:20 +0000
Message-ID: <453904.rc2644555297@nixpkgs.nixlore.dev>
In-Reply-To: <453904.patch.8fb60294ea97@nixpkgs.nixlore.dev>
References: <453904@nixpkgs.nixlore.dev> <453904.patch.8fb60294ea97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453904#discussion_r2644555297
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/javascript.section.md b/doc/languages-frameworks/javascript.section.md
> @@ -909,6 +909,86 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +          cp -r --no-preserve=mode ${my-deps.denoDeps}/.deno ./
> +          cp -r --no-preserve=mode ${my-deps.denoDeps}/vendor ./
> +
> +          # Now you can run the project using deps
> +          # you need to activate [deno's vendor feature](https://docs.deno.com/runtime/fundamentals/modules/#vendoring-remote-modules)
> +          # you need to use the `$DENO_DIR` env var, to point deno to the correct local cache
> +          DENO_DIR=./.deno deno run --cached-only --frozen --vendor ./main.ts
> +        '';

Can't we do this in a hook like pnpm does?
