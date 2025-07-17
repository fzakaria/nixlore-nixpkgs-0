From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] srcOnly: differentiate between computed and passed `drvAttrs` via `overrideAttrs`
Date: Thu, 17 Jul 2025 23:17:35 +0000
Message-ID: <425937.rc2214476480@nixpkgs.nixlore.dev>
In-Reply-To: <425937.rc2214457654@nixpkgs.nixlore.dev>
References: <425937@nixpkgs.nixlore.dev> <425937.rc2214457654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425937#discussion_r2214476480
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/src-only/default.nix b/pkgs/build-support/src-only/default.nix
> @@ -56,8 +55,27 @@ let
> [...]
> +# what arguments were effectively passed *to* mkDerivation as opposed to
> +# builtins.derivation (by mkDerivation). For example, stdenv.mkDerivation
> +# accepts an `env` attribute set which is postprocessed before being passed to
> +# builtins.derivation. This can lead to evaluation failures, if we assume
> +# that drvAttrs is equivalent to the arguments passed to mkDerivation.
> +# See https://github.com/NixOS/nixpkgs/issues/269539.
> +if lib.isDerivation attrs && attrs ? overrideAttrs then
> +  attrs.overrideAttrs (_finalAttrs: prevAttrs: argsToOverride prevAttrs)

A naive "pattern match" on the AST (`foo.overrideAttrs(bar: baz)`) would suggest that `bar` is `prevAttrs`, based on the wrong assumption that `baz` is not a function. Not too long ago that was the only possible use of `overrideAttrs`, so that's in people's muscle memory. Best to keep it explicit, I'd say.
