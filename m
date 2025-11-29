From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mathjax: migrate from nodePackages
Date: Sat, 29 Nov 2025 19:38:07 +0000
Message-ID: <465872.rc2573156780@nixpkgs.nixlore.dev>
In-Reply-To: <465872.rc2572932959@nixpkgs.nixlore.dev>
References: <465872@nixpkgs.nixlore.dev> <465872.rc2572932959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465872#discussion_r2573156780
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mathjax/package.nix b/pkgs/by-name/ma/mathjax/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  installPhase = ''
> +    mkdir -p $out/lib/node_modules/mathjax
> +
> +    mv * $out/lib/node_modules/mathjax
> +    # This is a MathJax v3 compat shim, notably still needed for sagemath
> +    ln -s $out/lib/node_modules/mathjax $out/lib/node_modules/mathjax/es5
> +  '';

D'oh!
