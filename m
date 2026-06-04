From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pigz: adopt and touch up
Date: Thu, 04 Jun 2026 23:51:12 +0000
Message-ID: <528109.rc3359522248@nixpkgs.nixlore.dev>
In-Reply-To: <528109.rc3359410511@nixpkgs.nixlore.dev>
References: <528109@nixpkgs.nixlore.dev> <528109.rc3359410511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528109#discussion_r3359522248
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pigz/package.nix b/pkgs/by-name/pi/pigz/package.nix
> @@ -17,31 +19,51 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    ncompress
> +  ];
> +
>    installPhase = ''
>      runHook preInstall
>  
>      install -Dm755 pigz "$out/bin/pigz"
>      ln -s pigz "$out/bin/unpigz"

I don't think it will be more concise, considering we still have to do symlinks for `unpigz` (same for man)
