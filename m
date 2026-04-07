From: "taylorhoward92" <taylorhoward92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ogre-next: add darwin support
Date: Tue, 07 Apr 2026 09:51:56 +0000
Message-ID: <501202.rc3044206353@nixpkgs.nixlore.dev>
In-Reply-To: <501202.rc2962813675@nixpkgs.nixlore.dev>
References: <501202@nixpkgs.nixlore.dev> <501202.rc2962813675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501202#discussion_r3044206353
X-GitHub-Login: taylorhoward92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/og/ogre-next/package.nix b/pkgs/by-name/og/ogre-next/package.nix
> @@ -73,18 +103,38 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +      {
> +        nativeBuildInputs = [ pkg-config ];
> +        buildInputs = [ finalAttrs.finalPackage ];
> +      }
> +      ''
> +        pkg-config --modversion OGRE | grep "${finalAttrs.version}"
> +        mkdir $out
> +      '';

Good pickup, thanks
