From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] srcOnly: differentiate between computed and passed `drvAttrs` via `overrideAttrs`
Date: Thu, 17 Jul 2025 23:00:28 +0000
Message-ID: <425937.rc2214456263@nixpkgs.nixlore.dev>
In-Reply-To: <425937.patch.f89a54c9ebc1@nixpkgs.nixlore.dev>
References: <425937@nixpkgs.nixlore.dev> <425937.patch.f89a54c9ebc1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425937#discussion_r2214456263
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/src-only/default.nix b/pkgs/build-support/src-only/default.nix
> @@ -56,8 +55,27 @@ let
> [...]
> +# If we are passed a derivation (based on stdenv*), we can use overrideAttrs to
> +# update the arguments to mkDerivation. This gives us the proper awareness of
> +# what arguments were effectively passed *to* mkDerivation as opposed to
> +# builtins.derivation (by mkDerivation). For example, stdenv.mkDerivation
> +# accepts an `env` attribute set which is postprocessed before being passed to
> +# builtins.derivation. This can lead to evaluation failures, if we assume
> +# that drvAttrs is equivalent to the arguments passed to mkDerivation.
> +# See https://github.com/NixOS/nixpkgs/issues/269539.

This is such a key insight. I love this.
