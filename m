From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flyspray: use cacert bundle instead of vendored CA bundle
Date: Sun, 25 Oct 2026 08:19:44 +0000
Message-ID: <578581.rc4370154096@nixpkgs.nixlore.dev>
In-Reply-To: <578581.patch.e69ef3fa8afd@nixpkgs.nixlore.dev>
References: <578581@nixpkgs.nixlore.dev> <578581.patch.e69ef3fa8afd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578581#discussion_r4370154096
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flyspray/package.nix b/pkgs/by-name/fl/flyspray/package.nix
> @@ -54,6 +55,11 @@ stdenv.mkDerivation (finalAttrs: {
>      DIR="$out/share/php/flyspray"
>      mkdir -p "$DIR"
>      cp -Tr "$src" "$DIR"
> +
> +    chmod u+w "$DIR/vendor/guzzle/guzzle/src/Guzzle/Http/Resources"

Should we also restore these perms again after?
