From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fff-c: init at 0.11.0
Date: Wed, 23 Sep 2026 21:40:41 +0000
Message-ID: <566135.rc4087583002@nixpkgs.nixlore.dev>
In-Reply-To: <566135.patch.0572ccb383a1@nixpkgs.nixlore.dev>
References: <566135@nixpkgs.nixlore.dev> <566135.patch.0572ccb383a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566135#discussion_r4087583002
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ff/fff-c/package.nix b/pkgs/by-name/ff/fff-c/package.nix
> @@ -0,0 +1,72 @@
> [...]
> +
> +  env.LIBGIT2_NO_VENDOR = "1";
> +
> +  buildPhase = ''
> +    runHook preBuild
> +    ${buildPackages.rust.envVars.setEnv} cargo cbuild -p fff-c -j $NIX_BUILD_CORES --release --frozen --prefix=${placeholder "out"} --target ${stdenv.hostPlatform.rust.rustcTarget}
> +    runHook postBuild
> +  '';

What's the reason for all the custom build phases?  Isn't this basically what `cargoBuildHook` does by default?  It might be a good idea to leave comments explaining why these overrides are necessary.
