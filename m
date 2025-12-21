From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs/mangowc: 0.10.7 -> 0.10.8
Date: Sun, 21 Dec 2025 19:40:26 +0000
Message-ID: <473045.rc2638058105@nixpkgs.nixlore.dev>
In-Reply-To: <473045.patch.39bc29f05be9@nixpkgs.nixlore.dev>
References: <473045@nixpkgs.nixlore.dev> <473045.patch.39bc29f05be9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473045#discussion_r2638058105
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mangowc/package.nix b/pkgs/by-name/ma/mangowc/package.nix
> @@ -57,6 +57,11 @@ stdenv.mkDerivation (finalAttrs: {
>      xwayland
>    ];
>  
> +  NIX_CFLAGS_COMPILE = [
> +    "-USYSCONFDIR"
> +    "-DSYSCONFDIR=\"${placeholder "out"}/etc\""
> +  ];
> +

let's
1. separate this into its own commit, as it's unrelated to the update
2. and move it to the module ~~commit~~ PR, as it'll make more sense there
