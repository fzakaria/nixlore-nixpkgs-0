From: "JarvisCraft" <JarvisCraft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-bundle: restrict squashfsTools reference to Linux
Date: Sun, 22 Mar 2026 19:21:55 +0000
Message-ID: <502281.rc2971957364@nixpkgs.nixlore.dev>
In-Reply-To: <502281.patch.c75583f32f06@nixpkgs.nixlore.dev>
References: <502281@nixpkgs.nixlore.dev> <502281.patch.c75583f32f06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502281#discussion_r2971957364
X-GitHub-Login: JarvisCraft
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

In this case, it may be worth also making `makeWrapper` optionally added to `nativeBuildInputs`.

Alternatively you could keep wrappping in all cases but append `PATH` conditionally (also
switching to `makeBinaryWrapper` as it is now preferrable).
