From: "ImSapphire" <ImSapphire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wayvr: 26.7.1 -> 26.8.0, fix xwayland-satellite executable path, fix uidev
Date: Mon, 10 Aug 2026 07:17:03 +0000
Message-ID: <550990.rc3747377365@nixpkgs.nixlore.dev>
In-Reply-To: <550990.rc3747101745@nixpkgs.nixlore.dev>
References: <550990@nixpkgs.nixlore.dev> <550990.rc3747101745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550990#discussion_r3747377365
X-GitHub-Login: ImSapphire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/wayvr/package.nix b/pkgs/by-name/wa/wayvr/package.nix
> @@ -77,6 +89,18 @@ rustPlatform.buildRustPackage (finalAttrs: {
>    ]
>    ++ lib.optionals withOpenVR [ "openvr" ];
>  
> +  postFixup = ''

though I think I should move `postFixup` after `postInstall` for readability sake, since that's the way they're executed in: https://github.com/NixOS/nixpkgs/blob/b5ffa231e5c16d8f265b3d0078636bad9ee83dd2/pkgs/stdenv/generic/setup.sh#L1777
