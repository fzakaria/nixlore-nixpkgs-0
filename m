From: "ImSapphire" <ImSapphire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wayvr: 26.7.1 -> 26.8.0, fix xwayland-satellite executable path, fix uidev
Date: Thu, 13 Aug 2026 17:57:24 +0000
Message-ID: <550990.rc3777836778@nixpkgs.nixlore.dev>
In-Reply-To: <550990.rc3747101745@nixpkgs.nixlore.dev>
References: <550990@nixpkgs.nixlore.dev> <550990.rc3747101745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550990#discussion_r3777836778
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

> So I guess you could do it in preFixup?

It seems like something in the fixup phase is completely overriding the RPATH, when I put it in `preFixup` the final RPATH is `/nix/store/73y0h8wcyhrviiqyyy0pwrggyirrgarm-dav1d-1.5.3/lib:/nix/store/71ng8shgss15xpxmjs935cjdxsq2jwxd-alsa-lib-1.2.16.1/lib:/nix/store/qqiqd3ah10x8hzsif4j1y4xc1miw23nx-glibc-2.42-67/lib:/nix/store/w2nk3f7prwzpm6h13rfxh8lh46yfdysj-gcc-15.3.0-lib/lib`
