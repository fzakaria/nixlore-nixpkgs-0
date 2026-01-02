From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] duplicati: add missing dependency (ngclient)
Date: Fri, 02 Jan 2026 23:55:44 +0000
Message-ID: <475704.rc2658561696@nixpkgs.nixlore.dev>
In-Reply-To: <475704.patch.0033813c4fdc@nixpkgs.nixlore.dev>
References: <475704@nixpkgs.nixlore.dev> <475704.patch.0033813c4fdc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475704#discussion_r2658561696
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/du/duplicati/package.nix b/pkgs/by-name/du/duplicati/package.nix
> @@ -66,6 +103,12 @@ buildDotnetModule rec {
>      "Duplicati.Service"
>    ];
>  
> +  postPatch = ''
> +    rm -rf Duplicati/Server/webroot/ngclient
> +    mkdir -p Duplicati/Server/webroot/ngclient
> +    cp -r ${ngclient}/browser/* Duplicati/Server/webroot/ngclient/

Can we symlink here?
