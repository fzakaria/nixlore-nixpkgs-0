From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyperpyyaml: mark broken for ruamel-yaml 0.19
Date: Sat, 28 Feb 2026 05:32:50 +0000
Message-ID: <493996.rc2867090196@nixpkgs.nixlore.dev>
In-Reply-To: <493996.rc2856023544@nixpkgs.nixlore.dev>
References: <493996@nixpkgs.nixlore.dev> <493996.rc2856023544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493996#discussion_r2867090196
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hyperpyyaml/default.nix b/pkgs/development/python-modules/hyperpyyaml/default.nix
> @@ -32,7 +33,14 @@ buildPythonPackage rec {
> [...]
> +    # requires ruamel.yaml>=0.17.28,<0.19.0 or tests fail
> +    (ruamel-yaml.overrideAttrs {
> +      src = fetchPypi {
> +        pname = "ruamel.yaml";
> +        version = "0.18.16";
> +        hash = "sha256-puWHUS88mYsiJdaKofNREcKfrRSu1WGibnP6tynsXlo=";
> +      };
> +    })

> Mixing different releases of the same package in nixpkgs is discouraged

Not just discouraged, it's simply not allowed within `python3Packages`.
