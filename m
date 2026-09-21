From: "SamirTalwar" <SamirTalwar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waybar: Supply the files referenced by the default config.jsonc
Date: Mon, 21 Sep 2026 07:11:24 +0000
Message-ID: <565031.rc4059950278@nixpkgs.nixlore.dev>
In-Reply-To: <565031.rc4054609652@nixpkgs.nixlore.dev>
References: <565031@nixpkgs.nixlore.dev> <565031.rc4054609652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565031#discussion_r4059950278
X-GitHub-Login: SamirTalwar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/waybar/package.nix b/pkgs/by-name/wa/waybar/package.nix
> @@ -192,10 +192,19 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -
> -    wrapProgram $out/bin/waybar-mediaplayer.py \
> +  # The default config.jsonc depends on mediaplayer.py and power_menu.xml, so
> +  # we package them too, and rewrite the config file to reference them.
> +  # Users who modify the default configuration will need to supply their own
> +  # copies in a stable location.
> +  preFixup = ''
> +    sed -i 's#$HOME/\.config/waybar#'$out'/etc/xdg/waybar#g' $out/etc/xdg/waybar/config.jsonc

I added a line to the PR description. As I don't use the media player functionality, I won't make it the default, as I wouldn't know how to test it properly. (I'm not averse to enabling it by default though.)
