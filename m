From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libappimage: add dev output
Date: Tue, 26 May 2026 08:23:46 +0000
Message-ID: <524183.rc3302308576@nixpkgs.nixlore.dev>
In-Reply-To: <524183.patch.96cba1fec038@nixpkgs.nixlore.dev>
References: <524183@nixpkgs.nixlore.dev> <524183.patch.96cba1fec038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524183#discussion_r3302308576
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libappimage/package.nix b/pkgs/by-name/li/libappimage/package.nix
> @@ -70,6 +75,16 @@ stdenv.mkDerivation (finalAttrs: {
>      "-DUSE_SYSTEM_XZ=1"
>    ];
>  
> +  postInstall = ''
> +    # somehow files are installed in both outputs and the fixup hooks fail...
> +    mv $dev/include/appimage/* $out/include/appimage

The includes should be in $dev, no?
