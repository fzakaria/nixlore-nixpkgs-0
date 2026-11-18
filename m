From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vulkan-loader: fix layer negotiation failure
Date: Wed, 18 Nov 2026 16:28:14 +0000
Message-ID: <585354.rc4617354409@nixpkgs.nixlore.dev>
In-Reply-To: <585354.rc4606570319@nixpkgs.nixlore.dev>
References: <585354@nixpkgs.nixlore.dev> <585354.rc4606570319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585354#discussion_r4617354409
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vu/vulkan-loader/package.nix b/pkgs/by-name/vu/vulkan-loader/package.nix
> @@ -26,7 +27,16 @@ stdenv.mkDerivation (finalAttrs: {
>      hash = "sha256-hm+e1rynOMa9uBGSzmxaYgzR32ZhWV9VC2q961UoCKo=";
>    };
>  
> -  patches = [ ./fix-pkgconfig.patch ];
> +  patches = [
> +    ./fix-pkgconfig.patch
> +    # Remove when included in a Vulkan SDK release.

I see... how silly of me to assume equal versions would be equivalent... then it is okay
