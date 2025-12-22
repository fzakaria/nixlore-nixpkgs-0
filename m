From: "aMOPel" <aMOPel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/45] fetchDenoDeps: init
Date: Mon, 22 Dec 2025 11:17:23 +0000
Message-ID: <453904.rc2639540788@nixpkgs.nixlore.dev>
In-Reply-To: <453904.rc2609111072@nixpkgs.nixlore.dev>
References: <453904@nixpkgs.nixlore.dev> <453904.rc2609111072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453904#discussion_r2639540788
X-GitHub-Login: aMOPel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/deno/fetch-deno-deps/default.nix b/pkgs/build-support/deno/fetch-deno-deps/default.nix
> @@ -0,0 +1,257 @@
> [...]
> +        defaultName = "denoDeps-fetched-${finalAttrs.pname}-${finalAttrs.version}";
> +      in
> +      {
> +        name =
> +          if enableAutoFodInvalidation then
> +            fodNameGenerator argsForFodInvalidation finalAttrs.pname finalAttrs.version
> +          else
> +            args.name or defaultName;

Thing is, my wrapper is a single function that return 3 derivations that form a dependency chain. The wrapper (`fetchDenoDeps`) is exposing 3 arguments that allow a user to pass args to each of those derivations individually.

`transformedDenoLock <- uses - fetched <- uses - denoDeps`

The wrapper is not a derivation, it just distributes arguments and composes the 3 derivations, so the enduser doesn't have to do that. So I don't see how this:

> For every wrapper, you need to use extendMkDerivation, including wrappers of your wrappers.

makes any sense. Constructing another surrounding derivation would just be unnecessary overhead.

Can you please read the whole file?
