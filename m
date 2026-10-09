From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] photocraft: init at 0.16.0
Date: Fri, 09 Oct 2026 08:41:14 +0000
Message-ID: <571418.rc4228270822@nixpkgs.nixlore.dev>
In-Reply-To: <571418.patch.f904ea2c9bfe@nixpkgs.nixlore.dev>
References: <571418@nixpkgs.nixlore.dev> <571418.patch.f904ea2c9bfe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571418#discussion_r4228270822
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ph/photocraft/package.nix b/pkgs/by-name/ph/photocraft/package.nix
> @@ -0,0 +1,153 @@
> [...]
> +        "image/qoi"
> +      ];
> +    })
> +  ];
> +
> +  postInstall = lib.optionalString stdenv.hostPlatform.isLinux ''
> +    mkdir -p $out/share/icons
> +    cp -R ${finalAttrs.src}/assets/app-icon/hicolor $out/share/icons/

The `finalAttrs.src` is unnecessary; everything is already unpacked. Using it will also mess up users that want to override `src` with a non-directory (ex. with a tarball, that the unpackPhase would otherwise unpack).
