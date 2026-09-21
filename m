From: "SamirTalwar" <SamirTalwar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waybar: Supply the files referenced by the default config.jsonc
Date: Mon, 21 Sep 2026 07:09:48 +0000
Message-ID: <565031.rc4059942225@nixpkgs.nixlore.dev>
In-Reply-To: <565031.rc4054609622@nixpkgs.nixlore.dev>
References: <565031@nixpkgs.nixlore.dev> <565031.rc4054609622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565031#discussion_r4059942225
X-GitHub-Login: SamirTalwar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/waybar/package.nix b/pkgs/by-name/wa/waybar/package.nix
> @@ -192,10 +192,19 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +
> +    cp $src/resources/custom_modules/power_menu.xml $out/etc/xdg/waybar/power_menu.xml
> +  ''
> +  + lib.optionalString withMediaPlayer ''
> +    cp $src/resources/custom_modules/mediaplayer.py $out/etc/xdg/waybar/waybar-mediaplayer.py
> +
> +    wrapProgram $out/etc/xdg/waybar/waybar-mediaplayer.py \
>        --prefix PYTHONPATH : "$PYTHONPATH:$out/${python3.sitePackages}"

Thanks for catching this. I naively assumed it'd be fine but only tested the power button changes. I have pushed a symlink as suggested.
