From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/45] fetchDenoDeps: init
Date: Thu, 11 Dec 2025 21:09:09 +0000
Message-ID: <453904.rc2612073665@nixpkgs.nixlore.dev>
In-Reply-To: <453904.rc2609111072@nixpkgs.nixlore.dev>
References: <453904@nixpkgs.nixlore.dev> <453904.rc2609111072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453904#discussion_r2612073665
X-GitHub-Login: RossSmyth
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

For every wrapper, you need to use `extendMkDerivation`, including wrappers of your wrappers. This makes idiomatic derivation constructors that have fixed-pointer arguments and proper overriding. Please make *all* of your wrappers, including your wrappers of wrappers, use this.
