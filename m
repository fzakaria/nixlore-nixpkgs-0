From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bs-manager: 1.5.6 -> 1.6.0
Date: Mon, 24 Aug 2026 21:47:22 +0000
Message-ID: <556190.rc3847737498@nixpkgs.nixlore.dev>
In-Reply-To: <556190.patch.027549061d05@nixpkgs.nixlore.dev>
References: <556190@nixpkgs.nixlore.dev> <556190.patch.027549061d05@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556190#discussion_r3847737498
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bs/bs-manager/package.nix b/pkgs/by-name/bs/bs-manager/package.nix
> @@ -132,7 +132,7 @@ buildNpmPackage (finalAttrs: {
>    ];
>  
>    passthru = {
> -    updateScript = nix-update-script { };
> +    updateScript = nix-update-script { extraArgs = ["--subpackage" "extraNpmDeps"]; };

Please use `--custom-dep` instead of `--subpackage`, that is the more appropriate flag here.
Also, please fix the formatting.
