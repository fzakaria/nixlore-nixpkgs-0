From: "uaiqop" <uaiqop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wordbook: 0.4.0 -> 1.0.0
Date: Thu, 30 Jul 2026 08:59:46 +0000
Message-ID: <544444.rc3681382886@nixpkgs.nixlore.dev>
In-Reply-To: <544444.rc3677001272@nixpkgs.nixlore.dev>
References: <544444@nixpkgs.nixlore.dev> <544444.rc3677001272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544444#discussion_r3681382886
X-GitHub-Login: uaiqop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wo/wordbook/package.nix b/pkgs/by-name/wo/wordbook/package.nix
> @@ -33,33 +50,54 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
> [...]
> +          ps: with ps; [
> +            pygobject3
> +            backports-zstd
> +            rapidfuzz
> +            pydantic
> +          ]
> +        )
> +      }/${python3.sitePackages}"

I try to using `--prefix PYTHONPATH : "$program_PYTHONPATH`, but after building,running `result/bin/wordbook` gave:

```
ModuleNotFoundError: No module named 'gi'
```
It seems `$program_PYTHONPATH` does not include all required Python dependencies, so I kept the explicit `python3.withPackages` approach to ensure `PYTHONPATH` is correctly set. I've re-tested and it works fine.
