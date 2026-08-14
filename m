From: "ImSapphire" <ImSapphire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wayvr: 26.7.1 -> 26.8.0, fix xwayland-satellite executable path, fix uidev
Date: Fri, 14 Aug 2026 01:43:00 +0000
Message-ID: <550990.rc3780397962@nixpkgs.nixlore.dev>
In-Reply-To: <550990.rc3747101745@nixpkgs.nixlore.dev>
References: <550990@nixpkgs.nixlore.dev> <550990.rc3747101745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550990#discussion_r3780397962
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

Moved to using `--add-needed` in `preFixup`
