From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lychee: 0.22.0 -> 0.23.0
Date: Tue, 03 Mar 2026 20:30:38 +0000
Message-ID: <490484.rc2880335539@nixpkgs.nixlore.dev>
In-Reply-To: <490484.patch.323805222262@nixpkgs.nixlore.dev>
References: <490484@nixpkgs.nixlore.dev> <490484.patch.323805222262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490484#discussion_r2880335539
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ly/lychee/package.nix b/pkgs/by-name/ly/lychee/package.nix
> @@ -33,17 +31,16 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
>  
>    nativeBuildInputs = [
> -    pkg-config
>      installShellFiles
>    ];
>  
> -  buildInputs = [ openssl ];
> +  SSL_CERT_FILE = "${cacert}/etc/ssl/certs/ca-bundle.crt";

You should be able to add `cacert` to `buildInputs` here. It has a setup hook that will set the relevant env var.
