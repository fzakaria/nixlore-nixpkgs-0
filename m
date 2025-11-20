From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.insightface: fix crash when running importsCheckPhase in the sandbox
Date: Thu, 20 Nov 2025 00:17:59 +0000
Message-ID: <463309.rc2543940120@nixpkgs.nixlore.dev>
In-Reply-To: <463309.rc2543929018@nixpkgs.nixlore.dev>
References: <463309@nixpkgs.nixlore.dev> <463309.rc2543929018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463309#discussion_r2543940120
X-GitHub-Login: sarahec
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

I'll close this. As you say, it's only a warning.
