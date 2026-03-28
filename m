From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] holo-cli: 0.5.0-unstable-2025-09-22 -> 0.5.0-unstable-2026-03-15
Date: Sat, 28 Mar 2026 17:15:54 +0000
Message-ID: <504411.rc3005066479@nixpkgs.nixlore.dev>
In-Reply-To: <504411.patch.01f56714cdc9@nixpkgs.nixlore.dev>
References: <504411@nixpkgs.nixlore.dev> <504411.patch.01f56714cdc9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504411#discussion_r3005066479
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ho/holo-cli/package.nix b/pkgs/by-name/ho/holo-cli/package.nix
> @@ -2,26 +2,52 @@
> [...]
> +      hash = "sha256-/Gw4ilFjfsMNS4em21Lkf4OmyjU0xHAKfmAXS6i320E=";
> +    })
> +  ];
> +
> +  cargoHash = "sha256-77aUfXcnVQLVEKQuUdBZ4k5/3rOoe9PvGC0AlJS0UJc=";
> +
> +  postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
> +    pushd $cargoDepsCopy/*/libyang4-sys-*

Here I had to change `cargoDepsCopy/libyang4..` -> `cargoDepsCopy/*/libyang4..`

See https://github.com/NixOS/nixpkgs/pull/387337#issuecomment-3939212115
