From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] backrest: 1.10.1 -> 1.13.0
Date: Sat, 20 Jun 2026 11:05:16 +0000
Message-ID: <491229.rc3446071960@nixpkgs.nixlore.dev>
In-Reply-To: <491229.rc3446050934@nixpkgs.nixlore.dev>
References: <491229@nixpkgs.nixlore.dev> <491229.rc3446050934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491229#discussion_r3446071960
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/backrest/package.nix b/pkgs/by-name/ba/backrest/package.nix
> @@ -68,16 +106,26 @@ buildGoModule {
> [...]
>  
> +  ldflags = [
> +    "-s"
> +    "-X main.version=${finalAttrs.version}"
> +  ];
> +
>    preBuild = ''
> +    ldflags+=" -X main.commit=$(cat COMMIT)"

`src.rev` would be a tag like `refs/tags/v1.13.0` but not a commit, I wanted to show a commit like upstream expects.
