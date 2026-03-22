From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-bundle: restrict squashfsTools reference to Linux
Date: Sun, 22 Mar 2026 19:27:00 +0000
Message-ID: <502281.rc2971963596@nixpkgs.nixlore.dev>
In-Reply-To: <502281.rc2971957364@nixpkgs.nixlore.dev>
References: <502281@nixpkgs.nixlore.dev> <502281.rc2971957364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502281#discussion_r2971963596
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargo-bundle/package.nix b/pkgs/by-name/ca/cargo-bundle/package.nix
> @@ -37,7 +37,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      openssl
>    ];
>  
> -  postFixup = ''
> +  # squashfs tools are needed to build appimages for Linux
> +  postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''

There is no need to wrap on darwin as of now, so I'll just move it to an optional dependency for Linux.
