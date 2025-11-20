From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.insightface: fix crash when running importsCheckPhase in the sandbox
Date: Thu, 20 Nov 2025 00:09:49 +0000
Message-ID: <463309.rc2543929018@nixpkgs.nixlore.dev>
In-Reply-To: <463309.patch.5c40671a0451@nixpkgs.nixlore.dev>
References: <463309@nixpkgs.nixlore.dev> <463309.patch.5c40671a0451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463309#discussion_r2543929018
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/insightface/default.nix b/pkgs/development/python-modules/insightface/default.nix
> @@ -30,13 +30,16 @@ buildPythonPackage rec {
> [...]
>    src = fetchPypi {
>      inherit pname version;
>      hash = "sha256-8ZH3GWEuuzcBj0GTaBRQBUTND4bm/NZ2wCPzVMZo3fc=";
>    };
>  
> +  postPatch = ''
> +    # silence matplotlib warning
> +    export MPLCONFIGDIR=$(mktemp -d)

Do we really need to add this if it's just a warning?
Also, `postPatch` doesn't seem like the right place. See https://github.com/NixOS/nixpkgs/pull/120300.
