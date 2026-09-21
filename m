From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.dask-glm: fixes
Date: Mon, 21 Sep 2026 20:21:58 +0000
Message-ID: <565343.rc4066085731@nixpkgs.nixlore.dev>
In-Reply-To: <565343.patch.0b326d2f44a7@nixpkgs.nixlore.dev>
References: <565343@nixpkgs.nixlore.dev> <565343.patch.0b326d2f44a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565343#discussion_r4066085731
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dask-glm/default.nix b/pkgs/development/python-modules/dask-glm/default.nix
> @@ -17,29 +23,39 @@
> [...]
> -      --replace-fail "if arr:" "if (arr is not None) and (arr.size > 0):"
> -  '';
> +  # # ValueError: The truth value of an empty array is ambiguous. Use `array.size > 0` to check that an array is not empty.
> +  # postPatch = ''
> +  #   substituteInPlace dask_glm/utils.py \
> +  #     --replace-fail "if arr:" "if (arr is not None) and (arr.size > 0):"
> +  # '';
> +

```suggestion
```
