From: "dmitriiStepanidenko" <dmitriiStepanidenko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] surrealist: 3.2.4 -> 3.6.1
Date: Sat, 06 Sep 2025 18:57:11 +0000
Message-ID: <439262.rc2328220823@nixpkgs.nixlore.dev>
In-Reply-To: <439262.rc2321199048@nixpkgs.nixlore.dev>
References: <439262@nixpkgs.nixlore.dev> <439262.rc2321199048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439262#discussion_r2328220823
X-GitHub-Login: dmitriiStepanidenko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/surrealist/package.nix b/pkgs/by-name/su/surrealist/package.nix
> @@ -46,31 +46,52 @@ let
> [...]
> +      "SOCKS_SERVER"
> +    ];
> +    nativeBuildInputs = [ bun ];
> +    dontConfigure = true;
> +    buildPhase = ''
> +      runHook preBuild
> +      bun install --no-progress --frozen-lockfile
> +      runHook postBuild

Also, bun install has a "--no-cache" option, but I was able to build with it (instead of declaring BUN_INSTALL_CACHE_DIR) only when "writableTmpDirAsHomeHook" was in nativeBuildInputs. I would make the assumption that bun just redirects everything into the tmp dir with this flag. So, your solution looks more reliable to me.
