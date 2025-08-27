From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] x{gamma,gc,host,kbutils,kill}: update (some), refactor & move to pkgs/by-name from xorg namespace
Date: Wed, 27 Aug 2025 23:28:43 +0000
Message-ID: <436034.rc2305554724@nixpkgs.nixlore.dev>
In-Reply-To: <436034.rc2304540453@nixpkgs.nixlore.dev>
References: <436034@nixpkgs.nixlore.dev> <436034.rc2304540453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436034#discussion_r2305554724
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xg/xgc/package.nix b/pkgs/by-name/xg/xgc/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +  ];
> +
> +  buildInputs = [
> +    libxaw
> +    libxt
> +  ];
> +
> +  installFlags = [ "appdefaultdir=$(out)/share/X11/app-defaults" ];

it is part of xorgs `builder.sh`
only a few packages need it tho
packages that need it try to write their app defaults into libxt's store path
