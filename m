From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hypothesis-jsonschema: init at 0.23.1
Date: Wed, 11 Feb 2026 17:05:55 +0000
Message-ID: <478136.rc2794456208@nixpkgs.nixlore.dev>
In-Reply-To: <478136.patch.6476fcee9432@nixpkgs.nixlore.dev>
References: <478136@nixpkgs.nixlore.dev> <478136.patch.6476fcee9432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478136#discussion_r2794456208
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hypothesis-jsonschema/default.nix b/pkgs/development/python-modules/hypothesis-jsonschema/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +  format = "setuptools";
> +
> +  src = fetchFromGitHub {
> +    owner = "python-jsonschema";
> +    repo = "hypothesis-jsonschema";
> +    rev = "fa38b03d8bb6f917ba749ef84ce1e4465d1e27cc";
> +    hash = "sha256-gZH+3PaoDE+l6Q/aXG9PzjzsqG5oCmZlTVGtl5HPc4w=";
> +  };

Since this project doesn't seem to have releases or tags on its source repository, targeting PyPI with the `version` might be better and more maintainable.
```suggestion
  src = fetchPypi {
    inherit (finalAttrs) pname version;
    hash = "";
  };
```
