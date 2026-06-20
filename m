From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fittrackee: 0.11.2 -> 1.3.3
Date: Sat, 20 Jun 2026 05:26:09 +0000
Message-ID: <444673.rc3445519043@nixpkgs.nixlore.dev>
In-Reply-To: <444673.patch.a73b37840cc2@nixpkgs.nixlore.dev>
References: <444673@nixpkgs.nixlore.dev> <444673.patch.a73b37840cc2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444673#discussion_r3445519043
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/periodiq/default.nix b/pkgs/development/python-modules/periodiq/default.nix
> @@ -26,7 +26,8 @@ buildPythonPackage rec {
>    postPatch = ''
>      substituteInPlace pyproject.toml \
>        --replace-fail 'poetry>=0.12' 'poetry-core' \
> -      --replace-fail 'poetry.masonry.api' 'poetry.core.masonry.api'
> +      --replace-fail 'poetry.masonry.api' 'poetry.core.masonry.api' \
> +      --replace-fail 'dramatiq = "^1.5"' 'dramatiq = ">=1.5, <3"'

Isn't this covered by `pythonRelaxDeps = [ "dramatiq" ]` below?
