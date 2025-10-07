From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] securefs: 0.13.1 -> 2.0.0
Date: Tue, 07 Oct 2025 11:44:38 +0000
Message-ID: <447057.rc2410346812@nixpkgs.nixlore.dev>
In-Reply-To: <447057.patch.fb77b0ee8f42@nixpkgs.nixlore.dev>
References: <447057@nixpkgs.nixlore.dev> <447057.patch.fb77b0ee8f42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447057#discussion_r2410346812
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/securefs/package.nix b/pkgs/by-name/se/securefs/package.nix
> @@ -3,26 +3,115 @@
> [...]
> +      (nix-update-script { })
> +    ];
> +  };
>  
> -  meta = with lib; {
> -    inherit (src.meta) homepage;
> +  meta = {
> +    inherit (finalAttrs.src.meta) homepage;

Do not use this pattern in meta as it makes the URL inaccessible while reviewing.
