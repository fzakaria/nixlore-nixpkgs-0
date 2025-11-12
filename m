From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildstream: Add support for bash/zsh completions
Date: Wed, 12 Nov 2025 12:58:45 +0000
Message-ID: <458634.rc2518216169@nixpkgs.nixlore.dev>
In-Reply-To: <458634.patch.a571ad40db5e@nixpkgs.nixlore.dev>
References: <458634@nixpkgs.nixlore.dev> <458634.patch.a571ad40db5e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458634#discussion_r2518216169
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/buildstream/package.nix b/pkgs/by-name/bu/buildstream/package.nix
> @@ -126,6 +133,12 @@ python3Packages.buildPythonApplication rec {
>      "tests/internals/cascache.py"
>    ];
>  
> +  postInstall = ''
> +    installShellCompletion --cmd bst \
> +      --bash $src/src/buildstream/data/bst \
> +      --zsh $src/src/buildstream/data/zsh/_bst

```suggestion
      --bash src/buildstream/data/bst \
      --zsh src/buildstream/data/zsh/_bst
```
we do not want to omit patches otherwise LGTM
