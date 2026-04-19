From: "EpicEric" <EpicEric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fyrox-project-manager{-unwrapped,}: init at 1.0.1
Date: Sun, 19 Apr 2026 11:21:24 +0000
Message-ID: <503737.rc3106737437@nixpkgs.nixlore.dev>
In-Reply-To: <503737.rc3105920031@nixpkgs.nixlore.dev>
References: <503737@nixpkgs.nixlore.dev> <503737.rc3105920031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503737#discussion_r3106737437
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fy/fyrox-project-manager/package.nix b/pkgs/by-name/fy/fyrox-project-manager/package.nix
> @@ -0,0 +1,99 @@
> [...]
> +          rustc
> +          cargo
> +        ]
> +      } \
> +      --suffix LD_LIBRARY_PATH : ${lib.makeLibraryPath finalAttrs.buildInputs} \
> +      --suffix PKG_CONFIG_PATH : ${
> +        lib.makeSearchPathOutput "dev" "lib/pkgconfig" finalAttrs.buildInputs
> +      }

I'm not entirely sure how cross-compilation works in nixpkgs :sweat_smile: I'll spend more time investigating this

I can remove rustc and cargo from the PATH, but it'd lead to runtime breakage on systems that do not have them installed
