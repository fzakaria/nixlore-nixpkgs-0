From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nodebb: init at 4.15.1
Date: Mon, 31 Aug 2026 22:20:08 +0000
Message-ID: <556079.rc3898918974@nixpkgs.nixlore.dev>
In-Reply-To: <556079.patch.d6a13c55b6cf@nixpkgs.nixlore.dev>
References: <556079@nixpkgs.nixlore.dev> <556079.patch.d6a13c55b6cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556079#discussion_r3898918974
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/nodebb/package.nix b/pkgs/by-name/no/nodebb/package.nix
> @@ -0,0 +1,120 @@
> [...]
> +    SHARP_FORCE_GLOBAL_LIBVIPS = "1";
> +  };
> +
> +  buildPhase = ''
> +    runHook preBuild
> +
> +    # sass-embedded is a required optionalDependency; fail if the path moves.
> +    substituteInPlace node_modules/sass-embedded/dist/lib/src/compiler-path.js \

can we move this in postPatch or preBuild?
