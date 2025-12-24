From: "aMOPel" <aMOPel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/45] fetchDenoDeps: init
Date: Wed, 24 Dec 2025 12:15:21 +0000
Message-ID: <453904.rc2645569805@nixpkgs.nixlore.dev>
In-Reply-To: <453904.rc2644555297@nixpkgs.nixlore.dev>
References: <453904@nixpkgs.nixlore.dev> <453904.rc2644555297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453904#discussion_r2645569805
X-GitHub-Login: aMOPel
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

Oh, there is a whole `buildDenoPackage` build helper, but it is not part of this PR as to not inflate its size any further (please don't start a discussion about this, I have been reslicing the components of this PR multiple times now)

So this example really is just a minimal form of that build helper to make the fetcher at least usable immediately.
