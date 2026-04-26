From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libcdio-paranoia: fix Darwin build by setting `CFLAGS=-std=gnu17`
Date: Sun, 26 Apr 2026 10:09:46 +0000
Message-ID: <513650.rc3143320075@nixpkgs.nixlore.dev>
In-Reply-To: <513650.patch.138a97c79309@nixpkgs.nixlore.dev>
References: <513650@nixpkgs.nixlore.dev> <513650.patch.138a97c79309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513650#discussion_r3143320075
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libcdio-paranoia/package.nix b/pkgs/by-name/li/libcdio-paranoia/package.nix
> @@ -30,7 +30,10 @@ stdenv.mkDerivation (finalAttrs: {
>      libiconv
>    ];
>  
> -  configureFlags = lib.optionals stdenv.hostPlatform.isDarwin [ "--disable-ld-version-script" ];
> +  configureFlags = [
> +    "CFLAGS=-std=gnu17"
> +  ]
> +  ++ lib.optionals stdenv.hostPlatform.isDarwin [ "--disable-ld-version-script" ];

https://github.com/NixOS/nixpkgs/issues/511329 advices against setting this conditionally, and against using `isDarwin`.

Does it work if you set it unconditionally?
