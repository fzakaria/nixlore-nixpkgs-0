From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] treewide: remove usage of CSC_IDENTITY_AUTO_DISCOVERY
Date: Mon, 08 Jun 2026 21:08:31 +0000
Message-ID: <523621.rc3376378921@nixpkgs.nixlore.dev>
In-Reply-To: <523621.rc3376290211@nixpkgs.nixlore.dev>
References: <523621@nixpkgs.nixlore.dev> <523621.rc3376290211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523621#discussion_r3376378921
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dr/drawio/package.nix b/pkgs/by-name/dr/drawio/package.nix
> @@ -64,19 +64,16 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    sed -i "/afterSign/d" electron-builder-linux-mac.json
> -  ''
> -  + ''
> +    electron_dist="$(mktemp -d)"
> +    cp -r ${electron.dist}/. "$electron_dist"
> +    chmod -R u+w "$electron_dist"
> +
>      npm exec electron-builder -- \

Alright, thanks.
Should be fixed.
