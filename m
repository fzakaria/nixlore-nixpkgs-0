From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] draco: move to by-name, minimize
Date: Thu, 25 Sep 2025 08:07:09 +0000
Message-ID: <440070.rc2378157625@nixpkgs.nixlore.dev>
In-Reply-To: <440070.patch.4f5c50df5581@nixpkgs.nixlore.dev>
References: <440070@nixpkgs.nixlore.dev> <440070.patch.4f5c50df5581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440070#discussion_r2378157625
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dr/draco/package.nix b/pkgs/by-name/dr/draco/package.nix
> @@ -67,12 +66,15 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    license = licenses.asl20;
> -    maintainers = with maintainers; [ jansol ];
> -    platforms = platforms.all;
> +    license = lib.licenses.asl20;
> +    maintainers = with lib.maintainers; [
> +      jansol
> +      yzx9
> +    ];

Could you remove jansol? I understood the comment above as they'd intend to drop maintainership entirely, having no use for this themselves.
