From: "UndefProphet" <UndefProphet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Hatsune miku windows linux cursors
Date: Mon, 15 Dec 2025 05:04:20 +0000
Message-ID: <470876.rc2617951403@nixpkgs.nixlore.dev>
In-Reply-To: <470876.rc2617863813@nixpkgs.nixlore.dev>
References: <470876@nixpkgs.nixlore.dev> <470876.rc2617863813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470876#discussion_r2617951403
X-GitHub-Login: UndefProphet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/hatsune-miku-windows-linux-cursors/package.nix b/pkgs/by-name/ha/hatsune-miku-windows-linux-cursors/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +stdenvNoCC.mkDerivation (finalAttrs: {
> +  pname = "hatsune-miku-windows-linux-cursors";
> +  version = "1.2.6";
> +
> +  src = fetchurl {
> +    url = "https://github.com/supermariofps/hatsune-miku-windows-linux-cursors/releases/download/${finalAttrs.version}/miku-cursor-linux.tar.xz";
> +    hash = "sha256-ahPuw5KJN1dbw1Q1QQ8nZBDImSRdDKmMf54cwj8fJok=";
> +  };

I checked the repo and the release for linux has the exact same content, it is just compressed. Instead of downloading the release i will fetchgit and use sparseCheckout to only download the linux version of the icon pack which should give about the same outcome.
