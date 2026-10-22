From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] python3Packages.litellm: 1.102.1 -> 1.106.2
Date: Thu, 22 Oct 2026 18:25:19 +0000
Message-ID: <568832.rc4352000814@nixpkgs.nixlore.dev>
In-Reply-To: <568832.rc4343373591@nixpkgs.nixlore.dev>
References: <568832@nixpkgs.nixlore.dev> <568832.rc4343373591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568832#discussion_r4352000814
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/litellm/default.nix b/pkgs/development/python-modules/litellm/default.nix
> @@ -85,15 +98,20 @@ buildPythonPackage rec {
> [...]
> +  patches = [
> +    # fix import race when offline
> +    ./model-cost-map-retry-wait-for-import.patch
> +  ];
> +
>    postPatch = ''
>      substituteInPlace pyproject.toml \
>        --replace-fail "maturin==1.15.0" "maturin==${maturin.version}"

this gave me `⚠️ Warning: Please use maturin in pyproject.toml with a version constraint, e.g. requires = ["maturin>=1.0,<2.0"]. This will become an error.` so I changed it to `"maturin>=1.0,<2.0"` instead
