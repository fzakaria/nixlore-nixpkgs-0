From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ntfsprogs-plus: correct build inputs
Date: Tue, 09 Dec 2025 02:09:50 +0000
Message-ID: <468921.rc2600803300@nixpkgs.nixlore.dev>
In-Reply-To: <468921.rc2600779846@nixpkgs.nixlore.dev>
References: <468921@nixpkgs.nixlore.dev> <468921.rc2600779846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468921#discussion_r2600803300
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nt/ntfsprogs-plus/package.nix b/pkgs/by-name/nt/ntfsprogs-plus/package.nix
> @@ -30,13 +30,17 @@ stdenv.mkDerivation (finalAttrs: {
>    nativeBuildInputs = [
>      autoreconfHook
>      pkg-config
> -  ];
>  
> -  buildInputs = [
> +    # autoreconf will not succeed without libgcrypt, maybe due to leftover checks from ntfs-3g?
>      libgcrypt

Make autoreconf happy? The build product is not linked to libgcrypt.
