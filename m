From: "jbgi" <jbgi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gancio: fix build by pinning nodejs
Date: Mon, 12 Jan 2026 15:21:44 +0000
Message-ID: <479380.rc2682742823@nixpkgs.nixlore.dev>
In-Reply-To: <479380.patch.264741c191a6@nixpkgs.nixlore.dev>
References: <479380@nixpkgs.nixlore.dev> <479380.patch.264741c191a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479380#discussion_r2682742823
X-GitHub-Login: jbgi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ga/gancio/package.nix b/pkgs/by-name/ga/gancio/package.nix
> @@ -4,10 +4,11 @@
> [...]
>    fetchYarnDeps,
>  
> +  yarn,
>    yarnConfigHook,
>    yarnBuildHook,
>    yarnInstallHook,
> -  nodejs,
> +  nodejs_22,

Could you pass ` nodejs = nodejs_22` in `top-level.nix` instead? ie, add
```nix
  gancio = callPackage ../by-name/ga/gancio/package.nix { nodejs = nodejs_22; };
```
above the `gancioPlugins` attribute.
