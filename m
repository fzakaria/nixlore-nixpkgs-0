From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib, mkDerivation: Document overriding functions
Date: Fri, 22 Aug 2025 21:24:37 +0000
Message-ID: <428563.rc2294774001@nixpkgs.nixlore.dev>
In-Reply-To: <428563.patch.b3255718ac50@nixpkgs.nixlore.dev>
References: <428563@nixpkgs.nixlore.dev> <428563.patch.b3255718ac50@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428563#discussion_r2294774001
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/customisation.nix b/lib/customisation.nix
> @@ -166,7 +166,16 @@ rec {
> [...]
> +          /**
> +            Change the arguments with which a certain function is called.
> +
> +            In some cases, you may find a list of possible attributes to pass in this function's `__functionArgs` attribute, but it will not be complete for an original function like `args@{foo, ...}: ...`, which accepts arbitrary attributes.
> +
> +            This function was provided by `lib.makeOverridable`.
> +          */
> +          newArgs: makeOverridable f (overrideWith newArgs)

Validated this with `:doc stdenv.override` in `nix repl -f.` ✅
