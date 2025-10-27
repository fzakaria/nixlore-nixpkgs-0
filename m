From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kmymoney: fix build for Qt 6.10
Date: Mon, 27 Oct 2025 09:30:32 +0000
Message-ID: <456023.rc2464966610@nixpkgs.nixlore.dev>
In-Reply-To: <456023.rc2464774291@nixpkgs.nixlore.dev>
References: <456023@nixpkgs.nixlore.dev> <456023.rc2464774291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456023#discussion_r2464966610
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/km/kmymoney/package.nix b/pkgs/by-name/km/kmymoney/package.nix
> @@ -77,6 +77,10 @@ stdenv.mkDerivation (finalAttrs: {
>      python3.pkgs.woob
>    ];
>  
> +  patches = [
> +    ./kmymoney-fix-build-against-qt-6-10.patch
> +  ];

I believe I've heard or read in the past, that it's preferred to have patches in-tree, so that no external source (beyond upstream) is needed to see what is being modified. Could be that I misremember, though. Would `fetchpatch` be preferred in this case here?
