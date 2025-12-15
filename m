From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Hatsune miku windows linux cursors
Date: Mon, 15 Dec 2025 04:01:45 +0000
Message-ID: <470876.rc2617863813@nixpkgs.nixlore.dev>
In-Reply-To: <470876.patch.8668bd5e7407@nixpkgs.nixlore.dev>
References: <470876@nixpkgs.nixlore.dev> <470876.patch.8668bd5e7407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470876#discussion_r2617863813
X-GitHub-Login: Prince213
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

Can we use the github repo directly with `fetchFromGitHub`?  Or, if downloading release assets is necessary, maybe try `fetchzip` instead.
