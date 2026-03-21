From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.escapism: fix build, enable tests, cleanup
Date: Sat, 21 Mar 2026 23:43:28 +0000
Message-ID: <501757.rc2970548017@nixpkgs.nixlore.dev>
In-Reply-To: <501757.patch.b1dc13c3ead1@nixpkgs.nixlore.dev>
References: <501757@nixpkgs.nixlore.dev> <501757.patch.b1dc13c3ead1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501757#discussion_r2970548017
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/escapism/default.nix b/pkgs/development/python-modules/escapism/default.nix
> @@ -2,18 +2,25 @@
> [...]
>  
> +  build-system = [
> +    setuptools
> +    setuptools-scm
> +  ];
> +
>    # No tests distributed
>    doCheck = false;

```suggestion
  nativeCheckInputs = [
    pytestCheckHook
  ];
```

Technically outside the scope of this PR, but it would be cool if we ran tests. :)
