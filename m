From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] awsume: migrate to pyproject
Date: Sat, 20 Jun 2026 09:43:22 +0000
Message-ID: <516129.rc3445826720@nixpkgs.nixlore.dev>
In-Reply-To: <516129.patch.a359c6be52fd@nixpkgs.nixlore.dev>
References: <516129@nixpkgs.nixlore.dev> <516129.patch.a359c6be52fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516129#discussion_r3445826720
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/aw/awsume/package.nix b/pkgs/by-name/aw/awsume/package.nix
> @@ -45,7 +47,18 @@ python3Packages.buildPythonApplication (finalAttrs: {
>      rm -f $out/bin/awsume.bat
>    '';
>  
> -  doCheck = false;
> +  preCheck = ''
> +    mkdir -p $NIX_BUILD_TOP/.home/.awsume

```suggestion
    mkdir -p $HOME/.awsume
```

Maybe use `$HOME` here, that works better with `nix-shell` / `nix develop`.
