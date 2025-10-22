From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gtts: unbreak after click update
Date: Wed, 22 Oct 2025 06:04:59 +0000
Message-ID: <454188.rc2450531162@nixpkgs.nixlore.dev>
In-Reply-To: <454188.rc2450291450@nixpkgs.nixlore.dev>
References: <454188@nixpkgs.nixlore.dev> <454188.rc2450291450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454188#discussion_r2450531162
X-GitHub-Login: ulrikstrid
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

That's a better idea, I'm not usually in the python space so I forgot. Thanks!
