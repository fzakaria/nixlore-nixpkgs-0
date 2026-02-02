From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mailpit: fix build on aarch64-linux
Date: Mon, 02 Feb 2026 09:46:18 +0000
Message-ID: <486143.rc2753455356@nixpkgs.nixlore.dev>
In-Reply-To: <486143.patch.d648f4b35251@nixpkgs.nixlore.dev>
References: <486143@nixpkgs.nixlore.dev> <486143.patch.d648f4b35251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486143#discussion_r2753455356
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mailpit/package.nix b/pkgs/by-name/ma/mailpit/package.nix
> @@ -61,41 +65,54 @@ let
> [...]
>      "-s"
> -    "-w"
>      "-X github.com/axllent/mailpit/config.Version=${version}"
>    ];
>  
>    preBuild = ''
> -    cp -r ${ui} server/ui/dist
> +    cp -r ${finalAttrs.passthru.ui} server/ui/dist

Does this do anything? I guess it makes the ui reachable using `overrideAttrs`?

EDIT: Never mind, I now see the commit message.
