From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib, mkDerivation: Document overriding functions
Date: Fri, 22 Aug 2025 21:40:43 +0000
Message-ID: <428563.rc2294800615@nixpkgs.nixlore.dev>
In-Reply-To: <428563.patch.b3255718ac50@nixpkgs.nixlore.dev>
References: <428563@nixpkgs.nixlore.dev> <428563.patch.b3255718ac50@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428563#discussion_r2294800615
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/customisation.nix b/lib/customisation.nix
> @@ -176,6 +185,16 @@ rec {
> [...]
> +
> +              This function is provided by `lib.makeOverridable`, and indirectly by `callPackage` among others, in order to make the combination of `override` and `overrideAttrs` work.
> +              Specifically, it re-adds the `override` attribute to the result of `overrideAttrs`.
> +
> +              The real implementation of `overrideAttrs` is provided by `stdenv.mkDerivation`.
> +            */
> +            # NOTE: part of the above documentation had to be duplicated in `mkDerivation`'s `overrideAttrs`.
> +            #       design/tech debt issue: https://github.com/NixOS/nixpkgs/issues/273815

Validated this with `:doc hello.overrideAttrs` in `nix repl -f.` ✅
