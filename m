From: "aln730" <aln730@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] timeular: 6.9.1 -> 6.9.5, rename to early
Date: Wed, 10 Jun 2026 07:14:27 +0000
Message-ID: <525187.rc3386244757@nixpkgs.nixlore.dev>
In-Reply-To: <525187.rc3383796358@nixpkgs.nixlore.dev>
References: <525187@nixpkgs.nixlore.dev> <525187.rc3383796358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525187#discussion_r3386244757
X-GitHub-Login: aln730
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ea/early/package.nix b/pkgs/by-name/ea/early/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +      ];
> +      platforms = [ "x86_64-linux" ];
> +      mainProgram = "early";
> +    };
> +  };
> +
> +in
> +stdenvNoCC.mkDerivation {

yeah tried it, vet failed since it checks the outer drv. __structuredAttrs doesn't pass through buildFHSEnv either so the wrapper's needed for both
