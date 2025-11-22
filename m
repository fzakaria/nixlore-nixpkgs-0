From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] python3Packages.pymorphy3: 2.0.4 -> 2.0.6
Date: Sat, 22 Nov 2025 16:29:35 +0000
Message-ID: <454488.rc2553228504@nixpkgs.nixlore.dev>
In-Reply-To: <454488.patch.69f35351053c@nixpkgs.nixlore.dev>
References: <454488@nixpkgs.nixlore.dev> <454488.patch.69f35351053c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454488#discussion_r2553228504
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pymorphy3/default.nix b/pkgs/development/python-modules/pymorphy3/default.nix
> @@ -2,44 +2,54 @@
> [...]
>  
> -  optional-dependencies.CLI = [ click ];
> -
> -  nativeCheckInputs = [ pytestCheckHook ] ++ optional-dependencies.CLI;
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +    click
> +  ];

```suggestion
    click
  ]
  ++ lib.flatten (lib.attrValues optional-dependencies);
```
