From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] weblate: 5.17 -> 2026.6.1
Date: Mon, 15 Jun 2026 22:02:44 +0000
Message-ID: <520436.rc3416834077@nixpkgs.nixlore.dev>
In-Reply-To: <520436.patch.9a4c4ed4491c@nixpkgs.nixlore.dev>
References: <520436@nixpkgs.nixlore.dev> <520436.patch.9a4c4ed4491c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520436#discussion_r3416834077
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/weblate/package.nix b/pkgs/by-name/we/weblate/package.nix
> @@ -93,27 +96,40 @@ python3Packages.buildPythonApplication (finalAttrs: {
> [...]
> +        "weblate-schemas"
> +        "weblate-language-data"
> +        "translation-finder"
> +        "translate-toolkit"
> +      ];
> +    in
> +    lib.concatMap (
> +      p: if lib.elem p.pname coreDeps then [ ] else [ p.pname ]

```suggestion
      p: if lib.elem (p.pname or "weblate-fonts") coreDeps then [ ] else [ p.pname ]
```
