From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fittrackee: 0.11.2 -> 1.3.3
Date: Sat, 20 Jun 2026 05:26:03 +0000
Message-ID: <444673.rc3445518953@nixpkgs.nixlore.dev>
In-Reply-To: <444673.patch.e44b628f92c4@nixpkgs.nixlore.dev>
References: <444673@nixpkgs.nixlore.dev> <444673.patch.e44b628f92c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444673#discussion_r3445518953
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flask-dramatiq/default.nix b/pkgs/development/python-modules/flask-dramatiq/default.nix
> @@ -31,7 +31,8 @@ buildPythonPackage {
>    postPatch = ''
>      substituteInPlace pyproject.toml \
>        --replace 'poetry>=0.12' 'poetry-core' \
> -      --replace 'poetry.masonry.api' 'poetry.core.masonry.api'
> +      --replace 'poetry.masonry.api' 'poetry.core.masonry.api' \
> +      --replace-fail 'dramatiq = "^1.5"' 'dramatiq = ">=1.5, <3"'

Can we use `pythonRelaxDeps`?
