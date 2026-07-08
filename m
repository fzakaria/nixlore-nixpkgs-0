From: "TyceHerrman" <TyceHerrman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proton-vpn: 6.5.0 -> 6.5.1
Date: Wed, 08 Jul 2026 12:45:21 +0000
Message-ID: <539399.rc3544012926@nixpkgs.nixlore.dev>
In-Reply-To: <539399.rc3541893776@nixpkgs.nixlore.dev>
References: <539399@nixpkgs.nixlore.dev> <539399.rc3541893776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539399#discussion_r3544012926
X-GitHub-Login: TyceHerrman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/proton-vpn/darwin.nix b/pkgs/by-name/pr/proton-vpn/darwin.nix
> @@ -4,15 +4,19 @@
> [...]
>    pname = "proton-vpn";
> -  version = "6.5.0";
> +  version = "6.5.1";
>  
>    src = fetchurl {
> -    url = "https://github.com/ProtonVPN/ios-mac-app/releases/download/mac%2F${finalAttrs.version}/ProtonVPN_mac_v${finalAttrs.version}.dmg";
> -    hash = "sha256-lB44pIA5AxdcYQ/iccWcqJDOrQkVLRVl0vy1HuPPl8o=";
> +    url = "https://vpn.protondownload.com/download/macos/${finalAttrs.version}/ProtonVPN_mac_v${finalAttrs.version}.dmg";

Changed to the `protonvpn.com/download/...` url

The previous `vpn.protondownload.com/download/...` URL was the DMG url advertised inside Proton’s Sparkle updater feed:

https://protonvpn.com/download/macos/updates/v5/sparkle.xml

But `https://protonvpn.com/download/macos/${version}/ProtonVPN_mac_v${version}.dmg` resolves to the same DMG and is clearer as an official source URL, so I agree it is a better package URL
