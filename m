From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.typing-validation: 1.2.12 -> 2.2.1
Date: Sat, 14 Nov 2026 07:50:55 +0000
Message-ID: <588004.rc4572358730@nixpkgs.nixlore.dev>
In-Reply-To: <588004.patch.c8d75bdbeb25@nixpkgs.nixlore.dev>
References: <588004@nixpkgs.nixlore.dev> <588004.patch.c8d75bdbeb25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588004#discussion_r4572358730
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/typing-validation/default.nix b/pkgs/development/python-modules/typing-validation/default.nix
> @@ -2,41 +2,47 @@
> [...]
>      tag = "v${version}";
> -    hash = "sha256-N0VAxlxB96NA01c/y4xtoLKoiqAxfhJJV0y/3w6H9ek=";
> +    hash = "sha256-zOVMSutuRh3+7hNB36NGBqHToxYD3QohTAMPWQcSjD8=";
>    };
>  
> +  postPatch = ''
> +    substituteInPlace pyproject.toml \
> +      --replace-fail "hatchling == 1.30.1" "hatchling"

```suggestion
      --replace-fail "hatchling ==" "hatchling >="
```
is future proof
