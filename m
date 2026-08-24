From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iptvnator: electron_41 -> electron_43
Date: Mon, 24 Aug 2026 06:07:24 +0000
Message-ID: <555320.rc3841042566@nixpkgs.nixlore.dev>
In-Reply-To: <555320.patch.11f9e8792a93@nixpkgs.nixlore.dev>
References: <555320@nixpkgs.nixlore.dev> <555320.patch.11f9e8792a93@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555320#discussion_r3841042566
X-GitHub-Login: doronbehar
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

The comment is relevant to the patch, not to all patches. Move it 2 lines down please. Maybe in the future more patches will be added and that change will be critical and distracting.
