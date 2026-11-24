From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.pip: unvendor dependencies
Date: Tue, 24 Nov 2026 21:12:34 +0000
Message-ID: <580509.rc4686617309@nixpkgs.nixlore.dev>
In-Reply-To: <580509.patch.291b8401a6b0@nixpkgs.nixlore.dev>
References: <580509@nixpkgs.nixlore.dev> <580509.patch.291b8401a6b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580509#discussion_r4686617309
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pip/default.nix b/pkgs/development/python-modules/pip/default.nix
> @@ -50,8 +69,37 @@ let
> [...]
> +
> +      find src/pip/_vendor -mindepth 1 -maxdepth 1 -type d -exec rm -r "{}" ";"
> +      substituteInPlace src/pip/_vendor/__init__.py \
> +        --replace-fail "DEBUNDLED = False" "DEBUNDLED = True"
> +      substituteInPlace pyproject.toml \
> +        --replace-fail '"src/pip/_vendor/**/*COPYING*",' "" \
> +        --replace-fail '"src/pip/_vendor/**/*LICENSE*",' ""
> +      cat pyproject.toml

```suggestion
```
