From: "SUBHAM-ROY" <SUBHAM-ROY@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iptvnator: electron_41 -> electron_43
Date: Mon, 24 Aug 2026 06:21:22 +0000
Message-ID: <555320.rc3841101445@nixpkgs.nixlore.dev>
In-Reply-To: <555320.rc3841042566@nixpkgs.nixlore.dev>
References: <555320@nixpkgs.nixlore.dev> <555320.rc3841042566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555320#discussion_r3841101445
X-GitHub-Login: SUBHAM-ROY
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ip/iptvnator/package.nix b/pkgs/by-name/ip/iptvnator/package.nix
> @@ -26,11 +26,19 @@ stdenv.mkDerivation (finalAttrs: {
>      hash = "sha256-LKLM9SQ7TJCmsH2cDN4GAkTbvMtEfsDA3y40i4dGqJs=";
>    };
>  
> +  # better-sqlite3 13.0.3 is needed to build against Electron 43; hand-ported
> +  # because upstream's equivalent change (https://github.com/4gray/iptvnator/pull/1415)
> +  # does not apply to the v0.22.0 manifests.
> +  patches = [
> +    ./better-sqlite3-13.patch

Makes sense. Done.
