From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-synapse: relax poetry-core dependency
Date: Sun, 05 Oct 2025 21:08:44 +0000
Message-ID: <448807.rc2404668815@nixpkgs.nixlore.dev>
In-Reply-To: <448807.rc2404420813@nixpkgs.nixlore.dev>
References: <448807@nixpkgs.nixlore.dev> <448807.rc2404420813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448807#discussion_r2404668815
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

The reason I bring this up is, I fixed this before and that's when I stumbled upon https://github.com/element-hq/synapse/blob/develop/pyproject.toml#L369-L376 (I'd like to point out the "runtime errors" part).

That's at least why I didn't change it to your suggestion back then.
