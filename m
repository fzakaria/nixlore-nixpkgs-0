From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] picgo: init at 2.5.0
Date: Mon, 09 Feb 2026 07:28:30 +0000
Message-ID: <488581.rc2781038074@nixpkgs.nixlore.dev>
In-Reply-To: <488581.patch.96fcf34d36ad@nixpkgs.nixlore.dev>
References: <488581@nixpkgs.nixlore.dev> <488581.patch.96fcf34d36ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488581#discussion_r2781038074
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/picgo/package.nix b/pkgs/by-name/pi/picgo/package.nix
> @@ -0,0 +1,119 @@
> [...]
> +      --set-default ELECTRON_OZONE_PLATFORM_HINT auto \
> +      --chdir "$out/lib/picgo"
> +
> +    # Install icons
> +    for size in 256x256 512x512; do
> +      if [ -f "build/icons/$size.png" ]; then
> +        mkdir -p $out/share/icons/hicolor/$size/apps
> +        cp "build/icons/$size.png" $out/share/icons/hicolor/$size/apps/${finalAttrs.pname}.png

Avoid interpolating the `pname` attribute. Ideally, a downstream user can change the `pname` attribute using `overrideAttrs` without altering the output of the derivation in any way.

Really, just remove all instances of pname.
