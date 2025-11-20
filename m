From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] navidrome: 0.58.0 -> 0.58.5
Date: Thu, 20 Nov 2025 15:23:21 +0000
Message-ID: <460795.rc2546514655@nixpkgs.nixlore.dev>
In-Reply-To: <460795.patch.0af070779e15@nixpkgs.nixlore.dev>
References: <460795@nixpkgs.nixlore.dev> <460795.patch.0af070779e15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460795#discussion_r2546514655
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/navidrome/package.nix b/pkgs/by-name/na/navidrome/package.nix
> @@ -55,14 +56,17 @@ buildGo124Module rec {
> [...]
>  
>    CGO_CFLAGS = lib.optionals stdenv.cc.isGNU [ "-Wno-return-local-addr" ];
>  
>    postPatch = ''
>      patchShebangs ui/bin/update-workbox.sh
> +
> +    # Allow older go versions
> +    sed -i go.mod -e 's/^go .*/go ${finalAttrs.passthru.go.version}/'

I get your sentiment. People pinning patch versions in go is stupid but we should keep the minor version to avoid any weird compile errors no one can easily decipher.
