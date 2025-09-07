From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: add uutils-coreutils stdenv (rebased)
Date: Sun, 07 Sep 2025 08:56:49 +0000
Message-ID: <439351.rc2328583503@nixpkgs.nixlore.dev>
In-Reply-To: <439351@nixpkgs.nixlore.dev>
References: <439351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439351#discussion_r2328583503
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2877,7 +2878,10 @@ with pkgs;
>      inherit (windows) libgnurx;
>    };
>  
> -  findutils = callPackage ../tools/misc/findutils { };
> +  findutils = callPackage ../tools/misc/findutils {
> +    coreutils =
> +      if stdenv.hostPlatform.useUutilsCoreutils or false then uutils-coreutils-minimal else gnu-coreutils;

Why is this necessary?
