From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.returns: fix test and re-enable mypy tests
Date: Wed, 07 Jan 2026 22:49:06 +0000
Message-ID: <476911.rc2670310156@nixpkgs.nixlore.dev>
In-Reply-To: <476911.patch.bbea02aa2cbd@nixpkgs.nixlore.dev>
References: <476911@nixpkgs.nixlore.dev> <476911.patch.bbea02aa2cbd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476911#discussion_r2670310156
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/returns/default.nix b/pkgs/development/python-modules/returns/default.nix
> @@ -42,18 +44,25 @@ buildPythonPackage rec {
>    nativeCheckInputs = [
>      anyio
>      httpx
> -    hypothesis
> +    # https://github.com/dry-python/returns/issues/2224
> +    (hypothesis.overrideAttrs (old: {

Please add a new attribute in `python-packages.nix`: https://github.com/NixOS/nixpkgs/pull/421201
