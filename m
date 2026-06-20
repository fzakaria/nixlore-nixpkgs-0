From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] awsume: migrate to pyproject
Date: Sat, 20 Jun 2026 09:43:37 +0000
Message-ID: <516129.rc3445827195@nixpkgs.nixlore.dev>
In-Reply-To: <516129.patch.a359c6be52fd@nixpkgs.nixlore.dev>
References: <516129@nixpkgs.nixlore.dev> <516129.patch.a359c6be52fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516129#discussion_r3445827195
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/aw/awsume/package.nix b/pkgs/by-name/aw/awsume/package.nix
> @@ -45,7 +47,18 @@ python3Packages.buildPythonApplication (finalAttrs: {
> [...]
>    '';
>  
> -  doCheck = false;
> +  preCheck = ''
> +    mkdir -p $NIX_BUILD_TOP/.home/.awsume
> +
> +    # required for test_safe_print.py
> +    touch $NIX_BUILD_TOP/.home/.awsume/config.yaml

```suggestion
    touch $HOME/.awsume/config.yaml
```

Here too
