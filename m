From: "schembriaiden" <schembriaiden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fladder: add darwin support
Date: Wed, 29 Apr 2026 06:41:01 +0000
Message-ID: <510266.rc3159050283@nixpkgs.nixlore.dev>
In-Reply-To: <510266.rc3157710864@nixpkgs.nixlore.dev>
References: <510266@nixpkgs.nixlore.dev> <510266.rc3157710864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510266#discussion_r3159050283
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/fladder/package.nix b/pkgs/by-name/fl/fladder/package.nix
> @@ -18,82 +22,114 @@
> [...]
> +    meta = sourceBuild.meta // {
> +      sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
> +      platforms = lib.platforms.darwin;
> +    };
>    };
> -})
> +in
> +if stdenv.hostPlatform.isDarwin && targetFlutterPlatform == "linux" then darwin else sourceBuild

Oh you're right, my bad... 😬️
