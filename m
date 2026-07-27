From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] navidromePlugins: refactor to add buildNavidromeRustPlugin; lyrics-plugin: init at 8.1.0
Date: Mon, 27 Jul 2026 21:17:21 +0000
Message-ID: <541813.rc3660965112@nixpkgs.nixlore.dev>
In-Reply-To: <541813.rc3660960276@nixpkgs.nixlore.dev>
References: <541813@nixpkgs.nixlore.dev> <541813.rc3660960276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541813#discussion_r3660965112
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2364,7 +2368,17 @@ with pkgs;
>  
>    nanoemoji = with python3Packages; toPythonApplication nanoemoji;
>  
> -  buildNavidromePlugin = callPackage ../by-name/na/navidrome/plugins/build-plugin.nix { };
> +  buildNavidromeGoPlugin = callPackage ../by-name/na/navidrome/plugins/build-go-plugin.nix { };
> +
> +  buildNavidromeRustPlugin =
> +    pkgsCross.wasi32.callPackage ../by-name/na/navidrome/plugins/build-rust-plugin.nix

See the the PR I linked below and my patchset for how I think this should be done
