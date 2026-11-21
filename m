From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aaaaxy: update to 1.8.34 and add Darwin support
Date: Sat, 21 Nov 2026 16:44:20 +0000
Message-ID: <521773.rc4653719977@nixpkgs.nixlore.dev>
In-Reply-To: <521773.patch.7c4803dd81bc@nixpkgs.nixlore.dev>
References: <521773@nixpkgs.nixlore.dev> <521773.patch.7c4803dd81bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521773#discussion_r4653719977
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/aa/aaaaxy/package.nix b/pkgs/by-name/aa/aaaaxy/package.nix
> @@ -66,60 +79,96 @@ buildGoModule (finalAttrs: {
> [...]
> +    ''}
> +
> +    ${lib.optionalString stdenv.hostPlatform.isDarwin ''
> +      # macOS app bundle creation
> +      app_dir="$out/Applications/aaaaxy.app/Contents"
> +      mkdir -p "$app_dir/"{MacOS,Resources}
> +
> +      mv "$out/bin/aaaaxy" "$app_dir/MacOS/aaaaxy"

this leaves us without a bin/aaaaxy on darwin, meta.mainProgram then points at nothing. why not use makeWrapper?
