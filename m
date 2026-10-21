From: "evanwporter" <evanwporter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sameboy: 1.0.2 -> 1.0.5, modernize, add darwin support
Date: Wed, 21 Oct 2026 22:55:09 +0000
Message-ID: <577087.rc4342804328@nixpkgs.nixlore.dev>
In-Reply-To: <577087.patch.e636df35188c@nixpkgs.nixlore.dev>
References: <577087@nixpkgs.nixlore.dev> <577087.patch.e636df35188c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577087#discussion_r4342804328
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sa/sameboy/package.nix b/pkgs/by-name/sa/sameboy/package.nix
> @@ -67,8 +108,11 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>        an emulator – from save states to scaling filters.
>      '';
> +    homepage = "https://sameboy.github.io";
> +    changelog = "https://github.com/LIJI32/SameBoy/releases/tag/${finalAttrs.src.tag}";
>      license = lib.licenses.mit;
>      maintainers = with lib.maintainers; [ NieDzejkob ];
> -    platforms = lib.platforms.linux;
> +    platforms = lib.platforms.linux ++ lib.platforms.darwin;

This can just be lib platforms unix
