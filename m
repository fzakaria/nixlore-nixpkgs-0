From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] handy: init at 0.8.3
Date: Mon, 04 May 2026 19:22:55 +0000
Message-ID: <507754.rc3183940821@nixpkgs.nixlore.dev>
In-Reply-To: <507754.patch.10d9c5372a0a@nixpkgs.nixlore.dev>
References: <507754@nixpkgs.nixlore.dev> <507754.patch.10d9c5372a0a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507754#discussion_r3183940821
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/handy/package.nix b/pkgs/by-name/ha/handy/package.nix
> @@ -0,0 +1,270 @@
> [...]
> +          ];
> +        }
> +      }"
> +    )
> +  '';
> +
> +  postFixup = lib.optionalString stdenv.hostPlatform.isDarwin ''
> +    install_name_tool -add_rpath ${onnxruntime}/lib \

Maybe use `finalAttrs.finalPackage.env.ORT_LIB_LOCATION` to not write that `lib.getLib` multiple times.
