From: "MDM23" <MDM23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] surrealist: 3.2.4 -> 3.5.3
Date: Mon, 01 Sep 2025 11:58:04 +0000
Message-ID: <432234.rc2313757185@nixpkgs.nixlore.dev>
In-Reply-To: <432234.r3173356371@nixpkgs.nixlore.dev>
References: <432234@nixpkgs.nixlore.dev> <432234.r3173356371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432234#discussion_r2313757185
X-GitHub-Login: MDM23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/surrealist/package.nix b/pkgs/by-name/su/surrealist/package.nix
> @@ -46,28 +46,48 @@ let
> [...]
> +    hash = "sha256-KVPKXbdVcNZf0MWnV0tvNG2F1mxkyfXcY/9pMWZVEAw=";
>    };
>  
>    cargoDeps = rustPlatform.fetchCargoVendor {
> -    inherit (finalAttrs) src cargoRoot;
> -    hash = "sha256-Su9ZOPIskV5poeS8pgtri+sZANBpdgnuCsQqE4WKFdA=";
> +    inherit (finalAttrs) src;
> +    sourceRoot = "${finalAttrs.src.name}/${finalAttrs.cargoRoot}";

Is changing the `sourceRoot` and removing `cargoRoot` really necessary?
