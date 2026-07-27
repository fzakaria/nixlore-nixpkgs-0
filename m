From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] navidromePlugins: Clean-up builder, to extendMkDerivation, use patched manifest
Date: Mon, 27 Jul 2026 21:39:32 +0000
Message-ID: <546416.rc3661093956@nixpkgs.nixlore.dev>
In-Reply-To: <546416.patch.2bd437890c5b@nixpkgs.nixlore.dev>
References: <546416@nixpkgs.nixlore.dev> <546416.patch.2bd437890c5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546416#discussion_r3661093956
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/navidrome/plugins/build-plugin.nix b/pkgs/by-name/na/navidrome/plugins/build-plugin.nix
> @@ -4,64 +4,74 @@
> [...]
> -      ${lib.getExe zip} \
> -        $out/share/${finalAttrs.pname}.ndp \
> -        plugin.wasm \
> -        manifest.json
> -      popd
> -      rm -r $out/bin
> -    '';
> +      postBuild = ''

maybe this should just be `buildPhase` wdyt
