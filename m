From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gtts: unbreak after click update
Date: Wed, 22 Oct 2025 03:07:38 +0000
Message-ID: <454188.rc2450291450@nixpkgs.nixlore.dev>
In-Reply-To: <454188.patch.cfc3026c045b@nixpkgs.nixlore.dev>
References: <454188@nixpkgs.nixlore.dev> <454188.patch.cfc3026c045b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454188#discussion_r2450291450
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gtts/default.nix b/pkgs/development/python-modules/gtts/default.nix
> @@ -27,6 +27,11 @@ buildPythonPackage rec {
>      hash = "sha256-ryTR7cESDO9pH5r2FBz+6JuNMEQr39hil/FSklgaIGg=";
>    };
> 
> +  postPatch = ''
> +    substituteInPlace pyproject.toml \
> +      --replace-fail '"click >=7.1, <8.2"' '"click >=7.1, <8.3"'

Use `pythonRelaxDeps`.
