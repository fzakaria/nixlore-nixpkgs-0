From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.slh-dsa: fix build
Date: Mon, 23 Mar 2026 08:50:53 +0000
Message-ID: <501442.rc2973653715@nixpkgs.nixlore.dev>
In-Reply-To: <501442.patch.cd309a70a77e@nixpkgs.nixlore.dev>
References: <501442@nixpkgs.nixlore.dev> <501442.patch.cd309a70a77e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501442#discussion_r2973653715
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/slh-dsa/default.nix b/pkgs/development/python-modules/slh-dsa/default.nix
> @@ -16,10 +19,25 @@ buildPythonPackage rec {
> [...]
> +    mypy
> +  ];
>  
>    pythonImportsCheck = [ "slhdsa" ];
>  
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +    pytest-xdist

Nice, I didn't know pytest-xdist just worked without any additional config. Really useful in this case!
