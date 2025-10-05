From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-synapse: relax poetry-core dependency
Date: Sun, 05 Oct 2025 14:36:51 +0000
Message-ID: <448807.rc2404514455@nixpkgs.nixlore.dev>
In-Reply-To: <448807.rc2404420813@nixpkgs.nixlore.dev>
References: <448807@nixpkgs.nixlore.dev> <448807.rc2404420813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448807#discussion_r2404514455
X-GitHub-Login: dotlambda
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

This is a build time dependency. If matrix-synapse fails to build, we'll surely notice. The upper bound just makes it more likely to fail to build for no reason.
