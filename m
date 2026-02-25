From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyperpyyaml: mark broken for ruamel-yaml 0.19
Date: Wed, 25 Feb 2026 23:31:43 +0000
Message-ID: <493996.rc2856023544@nixpkgs.nixlore.dev>
In-Reply-To: <493996.patch.287a3a8a4bc3@nixpkgs.nixlore.dev>
References: <493996@nixpkgs.nixlore.dev> <493996.patch.287a3a8a4bc3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493996#discussion_r2856023544
X-GitHub-Login: GaetanLepage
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

Then let's disable the test.
Mixing different releases of the same package in nixpkgs is discouraged as it can cause mismatches in users' environments.
Is `hyperpyyaml` fundamentally incompatible with 0.19, or is it just a non-crucial test that fails?
