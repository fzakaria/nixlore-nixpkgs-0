From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libressl: use the host CA bundle like openssl
Date: Tue, 27 Oct 2026 18:20:24 +0000
Message-ID: <576513.rc4392517467@nixpkgs.nixlore.dev>
In-Reply-To: <576513.patch.9dfc9b9542c6@nixpkgs.nixlore.dev>
References: <576513@nixpkgs.nixlore.dev> <576513.patch.9dfc9b9542c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576513#discussion_r4392517467
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libressl/default.nix b/pkgs/by-name/li/libressl/default.nix
> @@ -3,14 +3,21 @@
> [...]
>  let
>    ldLibPathEnvName = if stdenv.hostPlatform.isDarwin then "DYLD_LIBRARY_PATH" else "LD_LIBRARY_PATH";
>  
> +  # The host's CA bundle, at the same path as in openssl's use-etc-ssl-certs patches,
> +  # so that libressl follows CA updates of the host like openssl does.
> +  hostCaFile =
> +    if stdenv.hostPlatform.isDarwin then
> +      "/nix/var/nix/profiles/default/etc/ssl/certs/ca-bundle.crt"

hopefully we can unify both at some point...
