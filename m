From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/45] fetchDenoDeps: init
Date: Thu, 11 Dec 2025 04:43:39 +0000
Message-ID: <453904.rc2609111072@nixpkgs.nixlore.dev>
In-Reply-To: <453904.patch.c9801acc8c4f@nixpkgs.nixlore.dev>
References: <453904@nixpkgs.nixlore.dev> <453904.patch.c9801acc8c4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453904#discussion_r2609111072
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

Note that the way this is written, the user must pass `pname` and `version` unconditionally are required to be passed to the derivation, so the `args.name of defaultName`, even when `enableAutoFodInvalidation` is true.
