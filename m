From: "nacno-toporiame" <nacno-toporiame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mozc: make ibus dependency optional (opt-in)
Date: Mon, 26 Jan 2026 15:20:11 +0000
Message-ID: <483843.rc2728034188@nixpkgs.nixlore.dev>
In-Reply-To: <483843.rc2727797385@nixpkgs.nixlore.dev>
References: <483843@nixpkgs.nixlore.dev> <483843.rc2727797385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483843#discussion_r2728034188
X-GitHub-Login: nacno-toporiame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/mozc/package.nix b/pkgs/by-name/mo/mozc/package.nix
> @@ -89,20 +101,46 @@ buildBazelPackage rec {
> [...]
> +      direct \
> +      hiragana \
> +      katakana_full \
> +      katakana_half \
> +      properties \
> +      tool
> +    do
> +      ln -s "../icons/mozc/$icon_name.png" "$out/share/ibus-mozc/$icon_name.png"

Thanks for your advice!
I was referring to the approach of `fcitx5-mozc`, which symlinks the duplicate icons.
Does it make sense to symlink them or just copy and expect the filesystem or `nix store optimise` to deduplicate? I don't know if there's a practical difference.
