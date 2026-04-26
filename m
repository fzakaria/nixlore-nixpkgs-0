From: "al3xtjames" <al3xtjames@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libcdio-paranoia: fix Darwin build by setting `CFLAGS=-std=gnu17`
Date: Sun, 26 Apr 2026 10:19:35 +0000
Message-ID: <513650.rc3143330761@nixpkgs.nixlore.dev>
In-Reply-To: <513650.rc3143320075@nixpkgs.nixlore.dev>
References: <513650@nixpkgs.nixlore.dev> <513650.rc3143320075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513650#discussion_r3143330761
X-GitHub-Login: al3xtjames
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

`--disable-ld-version-script` was added for Darwin in https://github.com/NixOS/nixpkgs/commit/285ef9be090dbe5779e0439d2dfa949a5a829acf. I tried removing it and x86_64-darwin still builds fine, so I guess it's no longer needed. Let me remove it.
