From: "Xu-jinhua" <Xu-jinhua@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wechat: fix rendering with non-C numeric locales
Date: Tue, 08 Dec 2026 16:22:59 +0000
Message-ID: <539457.rc4843945574@nixpkgs.nixlore.dev>
In-Reply-To: <539457.rc4834394321@nixpkgs.nixlore.dev>
References: <539457@nixpkgs.nixlore.dev> <539457.rc4834394321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539457#discussion_r4843945574
X-GitHub-Login: Xu-jinhua
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/wechat/linux.nix b/pkgs/by-name/we/wechat/linux.nix
> @@ -185,6 +185,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>        --set XKB_CONFIG_ROOT "${xkeyboard-config}/share/X11/xkb" \
>        --set XLOCALEDIR "${libx11}/share/X11/locale" \
>        --set-default QT_AUTO_SCREEN_SCALE_FACTOR 1 \
> +      --set LC_NUMERIC C \

Thanks for the explanation! I’ve added a comment above `makeShellWrapper` explaining why `LC_NUMERIC=C` is needed for decimal-comma locales.
