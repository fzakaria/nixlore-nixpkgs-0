From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tandoor-recipes: add secretKeyFile option
Date: Tue, 15 Sep 2026 02:43:21 +0000
Message-ID: <553045.rc4011437508@nixpkgs.nixlore.dev>
In-Reply-To: <553045.patch.2d6f9970a396@nixpkgs.nixlore.dev>
References: <553045@nixpkgs.nixlore.dev> <553045.patch.2d6f9970a396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553045#discussion_r4011437508
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/tandoor-recipes.nix b/nixos/modules/services/misc/tandoor-recipes.nix
> @@ -26,12 +26,22 @@ let
> [...]
>        ${pkg}/bin/tandoor-recipes "$@"
>    '';
> +
> +  start = pkgs.writeShellScript "start" ''
> +    if [ -z "''${CREDENTIALS_DIRECTORY}/tandoor_secret_key" ]; then
> +      export SECRET_KEY=$(cat "''${CREDENTIALS_DIRECTORY}/tandoor_secret_key")
> +    fi
> +    ${pkg.python.pkgs.gunicorn}/bin/gunicorn recipes.wsgi

```suggestion
    exec ${pkg.python.pkgs.gunicorn}/bin/gunicorn recipes.wsgi
```
