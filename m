From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.overturemaps: enable tests
Date: Sun, 19 Jul 2026 00:26:56 +0000
Message-ID: <543365.rc3609487662@nixpkgs.nixlore.dev>
In-Reply-To: <543365.rc3609483497@nixpkgs.nixlore.dev>
References: <543365@nixpkgs.nixlore.dev> <543365.rc3609483497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543365#discussion_r3609487662
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ov/overturemaps/package.nix b/pkgs/by-name/ov/overturemaps/package.nix
> @@ -30,16 +30,29 @@ python3Packages.buildPythonPackage rec {
> [...]
> -  # Drop once tqdm 4.67.3 reaches master
> -  pythonRelaxDeps = [ "tqdm" ];
> -
>    pythonImportsCheck = [ "overturemaps" ];
>  
> +  preCheck = ''
> +    substituteInPlace pytest.ini \
> +      --replace-fail "testpaths = tests benchmarks" "testpaths = tests"

We only want to run the smoke test, not benchmarks
