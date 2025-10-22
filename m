From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.aiolifx: fix build to work with click 8.2.x
Date: Wed, 22 Oct 2025 02:23:22 +0000
Message-ID: <454382.rc2450233874@nixpkgs.nixlore.dev>
In-Reply-To: <454382.patch.b87416ff9546@nixpkgs.nixlore.dev>
References: <454382@nixpkgs.nixlore.dev> <454382.patch.b87416ff9546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454382#discussion_r2450233874
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiolifx/default.nix b/pkgs/development/python-modules/aiolifx/default.nix
> @@ -16,13 +15,17 @@ buildPythonPackage rec {
> [...]
> +    owner = "aiolifx";
> +    repo = "aiolifx";
> +    tag = version;
> +    hash = "sha256-9FTsY/VFfzLlDEjF8ueBQxr30YasdQwei1/KfHiXwMo=";
>    };
> 
> +  postPatch = ''
> +    substituteInPlace setup.py --replace-fail "click>=8.1.0,<8.2.0" "click>=8.1.0"

Use `pythonRelaxDeps`.
