From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-synapse: relax poetry-core dependency
Date: Sun, 05 Oct 2025 11:36:37 +0000
Message-ID: <448807.rc2404438602@nixpkgs.nixlore.dev>
In-Reply-To: <448807.rc2404420813@nixpkgs.nixlore.dev>
References: <448807@nixpkgs.nixlore.dev> <448807.rc2404420813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448807#discussion_r2404438602
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/matrix-synapse-unwrapped/package.nix b/pkgs/by-name/ma/matrix-synapse-unwrapped/package.nix
> @@ -31,7 +31,8 @@ python3Packages.buildPythonApplication rec {
> 
>    postPatch = ''
>      substituteInPlace pyproject.toml \
> -      --replace-fail "setuptools_rust>=1.3,<=1.11.1" "setuptools_rust<=1.12,>=1.3"
> +      --replace-fail "setuptools_rust>=1.3,<=1.11.1" "setuptools_rust<=1.12,>=1.3" \

Why though? There's a reason they are careful with upper bounds, so I'd argue it's not entirely wrong to check if we can relax whenever we run into it.
