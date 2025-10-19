From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libportal-qt: fix build against Qt 6.9+
Date: Sun, 19 Oct 2025 22:26:53 +0000
Message-ID: <453621.rc2443523403@nixpkgs.nixlore.dev>
In-Reply-To: <453621.patch.c1fccc2e4cd8@nixpkgs.nixlore.dev>
References: <453621@nixpkgs.nixlore.dev> <453621.patch.c1fccc2e4cd8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453621#discussion_r2443523403
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libportal/package.nix b/pkgs/by-name/li/libportal/package.nix
> @@ -68,6 +69,15 @@ stdenv.mkDerivation rec {
>      qt6Packages.qtbase
>    ];
>  
> +  patches = lib.optionals (variant == "qt6") [

Unless there would be too many rebuilds, might be better to make this unconditional so that we do not forget to remove this on update.
