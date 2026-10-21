From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] r2modman: 3.2.18 -> 3.2.20
Date: Wed, 21 Oct 2026 19:40:34 +0000
Message-ID: <556060.rc4341168502@nixpkgs.nixlore.dev>
In-Reply-To: <556060.rc4340354726@nixpkgs.nixlore.dev>
References: <556060@nixpkgs.nixlore.dev> <556060.rc4340354726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556060#discussion_r4341168502
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/r2/r2modman/package.nix b/pkgs/by-name/r2/r2modman/package.nix
> @@ -126,8 +116,6 @@ stdenv.mkDerivation (finalAttrs: {
>      })
>    ];
>  
> -  passthru.updateScript = ./update.sh;

Well the `nix-update-script` [is just nix-update under the hood](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/ni/nix-update/nix-update-script.nix). I'm not strongly against adding it but I mainly find it a bit annoying to have. R-ryantm checks packages without an update script a lot quicker with nixpkgs-update. Packages that have an update script have to go through the queue which takes currently [about 11 days](https://nixpkgs-update-logs.nixos.org/~supervisor/queue.html).
