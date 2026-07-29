From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] poetry: fix tests broken due to virtualenv update
Date: Wed, 29 Jul 2026 08:35:23 +0000
Message-ID: <546940.rc3672405339@nixpkgs.nixlore.dev>
In-Reply-To: <546940.patch.3c61e6a82f2d@nixpkgs.nixlore.dev>
References: <546940@nixpkgs.nixlore.dev> <546940.patch.3c61e6a82f2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546940#discussion_r3672405339
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/poetry/unwrapped.nix b/pkgs/by-name/po/poetry/unwrapped.nix
> @@ -45,6 +46,16 @@ buildPythonPackage rec {
> [...]
> +  patches = [
> +    # since virtualenv update to 21.6.1 the poetry tests do not pass.
> +    # This should be removed once the upstream PR is merged and released.
> +    # See : https://github.com/python-poetry/poetry/pull/10997
> +    (fetchpatch {
> +      url = "https://github.com/python-poetry/poetry/commit/bffb997db2bc76c232a981b9697cf9b9b8ef5a99.patch";
> +      hash = "sha256-cY4rQG/Fq+O90jV+plRIjzSxqeA00escLXt8F6ZSoqE=";
> +    })

This was already fixed upstream with https://github.com/python-poetry/poetry/pull/10994, see https://github.com/python-poetry/poetry/pull/10994#discussion_r3652767628 in particular.

Also FYI, unmerged commits should be vendored, not fetched. See [`pkgs/README.md`](https://github.com/NixOS/nixpkgs/blob/6fe06a3917acc6e6d1cde7ab28f1852d97a53682/pkgs/README.md#patches).
