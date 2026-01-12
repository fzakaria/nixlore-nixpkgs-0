From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gancio: fix build by pinning nodejs
Date: Mon, 12 Jan 2026 15:45:02 +0000
Message-ID: <479380.rc2682842277@nixpkgs.nixlore.dev>
In-Reply-To: <479380.rc2682742823@nixpkgs.nixlore.dev>
References: <479380@nixpkgs.nixlore.dev> <479380.rc2682742823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479380#discussion_r2682842277
X-GitHub-Login: eljamm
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

I certainly could and I would be happy to, but in my opinion this would make it unclear which node version is being pinned at a glance, thus hurting readability a bit. Also, I think we want to migrate away from using `top-level/all-packages.nix` because it's already way too big of a file.

How about we do `node = nodejs_22` in the `let in` block, instead?
