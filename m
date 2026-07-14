From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sequoia-sq: 1.3.1 -> 1.4.0
Date: Tue, 14 Jul 2026 11:16:59 +0000
Message-ID: <541659.rc3578470326@nixpkgs.nixlore.dev>
In-Reply-To: <541659.patch.94e565a31d64@nixpkgs.nixlore.dev>
References: <541659@nixpkgs.nixlore.dev> <541659.patch.94e565a31d64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541659#discussion_r3578470326
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/sequoia-sq/package.nix b/pkgs/by-name/se/sequoia-sq/package.nix
> @@ -45,17 +50,21 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      export SSL_CERT_FILE=${cacert}/etc/ssl/certs/ca-bundle.crt
>    '';
>  
> -  env.ASSET_OUT_DIR = "/tmp/";
> +  env.ASSET_OUT_DIR = "target";
>  
> -  doCheck = true;
> +  # key-store tests need a daemon the macOS build sandbox blocks (EPERM)

Does __darwinAllowLocalNetworking = true; help?
