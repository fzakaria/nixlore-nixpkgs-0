From: "jemand771" <jemand771@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] headlamp: 0.43.0 -> 0.44.0
Date: Fri, 31 Jul 2026 10:47:11 +0000
Message-ID: <547527.rc3689885659@nixpkgs.nixlore.dev>
In-Reply-To: <547527.patch.ecd1ff9d0b69@nixpkgs.nixlore.dev>
References: <547527@nixpkgs.nixlore.dev> <547527.patch.ecd1ff9d0b69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547527#discussion_r3689885659
X-GitHub-Login: jemand771
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/headlamp-server/package.nix b/pkgs/by-name/he/headlamp-server/package.nix
> @@ -17,12 +18,15 @@ buildGoModule rec {
>      owner = "kubernetes-sigs";
>      repo = "headlamp";
>      tag = "v${version}";
> -    hash = "sha256-6TGKBKR0WR4Xv7lGCgMFVG/nc19oMOP5cJcgT0bw6Ag=";
> +    hash = "sha256-khDx0/5PEmbfS5iGicVH182ZxysapQG0rqbmp9rBxIk=";
> +    postFetch = ''
> +      ${lib.getExe npm-lockfile-fix} $out/app/package-lock.json
> +    '';

`postFetch` in `src` feels _very_ cursed, but beats vendoring the lockfile, I guess
