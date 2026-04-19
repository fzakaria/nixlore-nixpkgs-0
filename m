From: "EpicEric" <EpicEric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fyrox-project-manager{-unwrapped,}: init at 1.0.1
Date: Sun, 19 Apr 2026 13:17:57 +0000
Message-ID: <503737.rc3106882473@nixpkgs.nixlore.dev>
In-Reply-To: <503737.rc3105920031@nixpkgs.nixlore.dev>
References: <503737@nixpkgs.nixlore.dev> <503737.rc3105920031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503737#discussion_r3106882473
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

I've made adjustments such as changing the PATH binaries to come from buildPackages and use --suffix (so that they can be overwritten by user environments). Not entirely sure whether this solves the cross-compilation concerns, but PKG_CONFIG_PATH and LD_LIBRARY_PATH are both necessary to run the program (given that fyrox-project-manager dynamically loads these libraries at runtime)
