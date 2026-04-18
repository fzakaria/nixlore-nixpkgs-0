From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fyrox-project-manager{-unwrapped,}: init at 1.0.1
Date: Sat, 18 Apr 2026 22:14:43 +0000
Message-ID: <503737.rc3105920031@nixpkgs.nixlore.dev>
In-Reply-To: <503737.patch.bc5c758308ac@nixpkgs.nixlore.dev>
References: <503737@nixpkgs.nixlore.dev> <503737.patch.bc5c758308ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503737#discussion_r3105920031
X-GitHub-Login: SuperSandro2000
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

I am not sure if this works well with cross, it probably doesn't. 

Also do we really want to force those versions? Might people not use rustup or so in their project?
