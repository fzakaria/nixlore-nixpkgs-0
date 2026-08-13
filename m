From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wayvr: 26.7.1 -> 26.8.0, fix xwayland-satellite executable path, fix uidev
Date: Thu, 13 Aug 2026 18:55:15 +0000
Message-ID: <550990.rc3778244992@nixpkgs.nixlore.dev>
In-Reply-To: <550990.rc3747101745@nixpkgs.nixlore.dev>
References: <550990@nixpkgs.nixlore.dev> <550990.rc3747101745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550990#discussion_r3778244992
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/wayvr/package.nix b/pkgs/by-name/wa/wayvr/package.nix
> @@ -77,6 +89,18 @@ rustPlatform.buildRustPackage (finalAttrs: {
>    ]
>    ++ lib.optionals withOpenVR [ "openvr" ];
>  
> +  postFixup = ''

It's probably stripping rpaths that don't provide any needed libraries. You could also use `patchelf --add-needed` instead and add `autoPatchelfHook` to nativeBuildInputs
