From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] installFonts: add `{include,exclude}Fonts`
Date: Thu, 30 Apr 2026 17:03:47 +0000
Message-ID: <513516.rc3169591860@nixpkgs.nixlore.dev>
In-Reply-To: <513516.rc3144480569@nixpkgs.nixlore.dev>
References: <513516@nixpkgs.nixlore.dev> <513516.rc3144480569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513516#discussion_r3169591860
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/installFonts/install-fonts.sh b/pkgs/by-name/in/installFonts/install-fonts.sh
> @@ -29,29 +29,54 @@ installFont() {
> [...]
> +    findExpr+=( -iname "*.$ext" )
> +  fi
> +
> +  for p in "${excludeFonts[@]}"; do
> +    findExpr+=( -not -iname "$p.$ext" )
> +  done
> +
> +  find . -type f "${findExpr[@]}" -print0 | \

This might not be necessary actually, turns out.There's a PR specific to ibm-plex that might be a better way to go. I'll keep an eye on it!
