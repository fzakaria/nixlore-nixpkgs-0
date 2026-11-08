From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mathemagix: fix build by pinning SIMD to sse2
Date: Sun, 08 Nov 2026 10:23:49 +0000
Message-ID: <584669.rc4505871849@nixpkgs.nixlore.dev>
In-Reply-To: <584669.patch.bbc9fb975354@nixpkgs.nixlore.dev>
References: <584669@nixpkgs.nixlore.dev> <584669.patch.bbc9fb975354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584669#discussion_r4505871849
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mathemagix/package.nix b/pkgs/by-name/ma/mathemagix/package.nix
> @@ -34,6 +34,8 @@ stdenv.mkDerivation (finalAttrs: {
>      bison
>    ];
>  
> +  configureFlags = lib.optional stdenv.hostPlatform.isx86_64 "--enable-simd=sse2";
> +

```suggestion
  configureFlags = lib.optionals stdenv.hostPlatform.isx86_64 ["--enable-simd=sse2"];

```
