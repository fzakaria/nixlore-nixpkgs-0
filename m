From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] man-pages: 6.16 -> 6.17, split outputs, add passthru test
Date: Sun, 01 Mar 2026 15:47:15 +0000
Message-ID: <490910.rc2869265730@nixpkgs.nixlore.dev>
In-Reply-To: <490910.rc2869108436@nixpkgs.nixlore.dev>
References: <490910@nixpkgs.nixlore.dev> <490910.rc2869108436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490910#discussion_r2869265730
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/man-pages/package.nix b/pkgs/by-name/ma/man-pages/package.nix
> @@ -24,13 +34,15 @@ stdenv.mkDerivation (finalAttrs: {
>    ];
>  
>    dontBuild = true;
> -  enableParallelInstalling = true;
> +  enableParallelBuilding = true;

No, it has an effect on installPhase too. But the old way is clearer, so I reverted this. (I think I had enabled the build phase at some point in this PR, which is why I made this change.)
