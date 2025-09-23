From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.locust: fix locust and locust.webui builds
Date: Tue, 23 Sep 2025 08:44:58 +0000
Message-ID: <441374.rc2371602902@nixpkgs.nixlore.dev>
In-Reply-To: <441374.patch.47ea10eaabd5@nixpkgs.nixlore.dev>
References: <441374@nixpkgs.nixlore.dev> <441374.patch.47ea10eaabd5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441374#discussion_r2371602902
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/locust/webui.nix b/pkgs/development/python-modules/locust/webui.nix
> @@ -1,30 +1,35 @@
> [...]
> +    yarn-berry
> +    yarn-berry.yarnBerryConfigHook
>      nodejs
>    ];
>  
> +  buildPhase = ''
> +    yarn build
> +  '';

todo: 

- [ ] when overriding the `buildPhase`, make sure to add `runHook` calls:


```suggestion
  buildPhase = ''
    runHook preBuild
    yarn build
    runHook postBuild
  '';
```

so that when someone overrides the package and adds one of these hooks, it doesn't get ignored.

Reference:

https://github.com/NixOS/nixpkgs/blob/7ea43b194fff615fe75741cf258988d6571623e0/pkgs/README.md?plain=1#L1185
